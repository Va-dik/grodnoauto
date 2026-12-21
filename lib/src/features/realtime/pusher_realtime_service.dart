import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/api_client/enum/http_method_enum.dart';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

/// Сигнал живого обновления. Содержимое не несёт данных для UI:
/// по нему экраны перечитывают API, сервер — источник правды.
sealed class RealtimeSignal {
  const RealtimeSignal();
}

/// Активность в заявках пользователя (`ticketActivity`).
final class TicketActivitySignal extends RealtimeSignal {
  const TicketActivitySignal({
    required this.ticketId,
    required this.activity,
    required this.authorType,
  });

  final int? ticketId;

  /// created | comment | status | deleted
  final String? activity;

  /// USER | ADMIN
  final String? authorType;
}

/// Новое уведомление (`notification.received`).
final class NotificationReceivedSignal extends RealtimeSignal {
  const NotificationReceivedSignal({this.notificationId});

  final int? notificationId;
}

/// Соединение восстановлено после обрыва: события за время офлайна
/// могли потеряться, счётчик и открытые списки нужно перечитать.
final class RealtimeReconnectedSignal extends RealtimeSignal {
  const RealtimeReconnectedSignal();
}

/// Pusher-подписки авторизованного пользователя:
/// `private-user-tickets.{user_id}` и `private-notifications.{user_id}`.
///
/// Авторизация приватных каналов — `POST broadcasting/auth` с тем же
/// Bearer-токеном, что и остальные запросы API (через [ApiClient],
/// поэтому работает и refresh при 401). `authParams` с заголовками
/// пакет на мобильных не поддерживает, поэтому используется
/// `onAuthorizer`.
class PusherRealtimeService {
  PusherRealtimeService._();

  static final PusherRealtimeService instance = PusherRealtimeService._();

  // Публичный ключ приложения, тот же виден в коде сайта.
  static const _apiKey = '89840edbf644af0e56b0';
  static const _cluster = 'eu';

  final PusherChannelsFlutter _pusher = PusherChannelsFlutter.getInstance();
  final StreamController<RealtimeSignal> _signals =
      StreamController<RealtimeSignal>.broadcast();

  Stream<RealtimeSignal> get signals => _signals.stream;

  int? _userId;
  bool _hasConnected = false;
  Future<void>? _connecting;

  String _ticketsChannel(int userId) => 'private-user-tickets.$userId';
  String _notificationsChannel(int userId) => 'private-notifications.$userId';

  /// Подписаться после входа. Повторный вызов для того же пользователя
  /// ничего не делает; смена аккаунта переподписывает на новые каналы.
  Future<void> connect(int userId) {
    if (_userId == userId) return _connecting ?? Future<void>.value();
    final future = _connect(userId);
    _connecting = future;
    return future.whenComplete(() {
      if (identical(_connecting, future)) _connecting = null;
    });
  }

  Future<void> _connect(int userId) async {
    if (_userId != null) await disconnect();
    _userId = userId;
    _hasConnected = false;
    try {
      await _pusher.init(
        apiKey: _apiKey,
        cluster: _cluster,
        // authEndpoint не задаём: с ним пакет сам ходит на авторизацию
        // без Bearer и подписка падает. onAuthorizer — вместо него.
        onAuthorizer: _authorize,
        onEvent: _onEvent,
        onConnectionStateChange: _onConnectionStateChange,
        onError: (message, code, error) {
          _debugLog('error code=$code message=$message');
        },
        onSubscriptionError: (message, error) {
          _debugLog('subscription error: $message error=$error');
        },
        onSubscriptionSucceeded: (channelName, data) {
          _debugLog('subscribed $channelName');
        },
      );
      await _pusher.subscribe(channelName: _ticketsChannel(userId));
      await _pusher.subscribe(channelName: _notificationsChannel(userId));
      await _pusher.connect();
      _debugLog('connecting user=$userId');
    } catch (error, stackTrace) {
      // Живое обновление — не критичный путь: без него приложение
      // работает как раньше, данные обновятся при перезаходе.
      log('Pusher connect failed', error: error, stackTrace: stackTrace);
      _userId = null;
    }
  }

  /// Отписаться при выходе / истечении сессии.
  Future<void> disconnect() async {
    final userId = _userId;
    _userId = null;
    _hasConnected = false;
    if (userId == null) return;
    try {
      await _pusher.unsubscribe(channelName: _ticketsChannel(userId));
      await _pusher.unsubscribe(channelName: _notificationsChannel(userId));
      await _pusher.disconnect();
      _debugLog('disconnected user=$userId');
    } catch (error, stackTrace) {
      log('Pusher disconnect failed', error: error, stackTrace: stackTrace);
    }
  }

  Future<dynamic> _authorize(
    String channelName,
    String socketId,
    dynamic options,
  ) async {
    _debugLog('authorizing $channelName');
    try {
      final response = await ApiClient().request(
        endpoint: ApiUrlsConstant.broadcastingAuth,
        method: HttpMethodsEnum.post,
        body: {'socket_id': socketId, 'channel_name': channelName},
        requiresAuth: true,
      );
      final data = response.data;
      _debugLog(
        'auth $channelName status=${response.statusCode} '
        'hasAuth=${data is Map && data['auth'] != null}',
      );
      if (data is Map) return Map<String, dynamic>.from(data);
      throw StateError('Broadcasting auth: unexpected response');
    } catch (error) {
      _debugLog('auth $channelName failed: $error');
      rethrow;
    }
  }

  void _onConnectionStateChange(dynamic currentState, dynamic previousState) {
    final current = currentState.toString().toUpperCase();
    _debugLog('connection $previousState -> $currentState');
    if (current != 'CONNECTED') return;
    if (_hasConnected) {
      _signals.add(const RealtimeReconnectedSignal());
    }
    _hasConnected = true;
  }

  void _onEvent(PusherEvent event) {
    _debugLog('event ${event.channelName} ${event.eventName}');
    final payload = _decodePayload(event.data);
    switch (event.eventName) {
      case 'ticketActivity':
        _signals.add(
          TicketActivitySignal(
            ticketId: _asInt(payload['ticket_id']),
            activity: payload['activity']?.toString(),
            authorType: payload['author_type']?.toString(),
          ),
        );
      case 'notification.received':
        _signals.add(
          NotificationReceivedSignal(
            notificationId: _asInt(payload['notification_id']),
          ),
        );
    }
  }

  Map<String, dynamic> _decodePayload(dynamic data) {
    if (data is Map) return Map<String, dynamic>.from(data);
    if (data is String && data.isNotEmpty) {
      try {
        final decoded = jsonDecode(data);
        if (decoded is Map) return Map<String, dynamic>.from(decoded);
      } catch (_) {
        // Payload — только сигнал, битый JSON не должен ронять подписку.
      }
    }
    return const {};
  }

  static int? _asInt(Object? value) => switch (value) {
    final int number => number,
    final num number => number.toInt(),
    final String text => int.tryParse(text),
    _ => null,
  };

  void _debugLog(String message) {
    if (kDebugMode) debugPrint('[PUSHER] $message');
  }
}
