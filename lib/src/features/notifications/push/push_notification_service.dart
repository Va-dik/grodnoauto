import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/api_client/enum/http_method_enum.dart';
import 'package:grodno_sto/src/features/auth/presentation/bloc/sms_auth_bloc.dart';
import 'package:grodno_sto/src/features/notifications/data/datasources/remote/notification_remote_data_source.dart';
import 'package:grodno_sto/src/features/notifications/data/repositories/notification_repository_impl.dart';
import 'package:grodno_sto/src/features/notifications/presentation/pages/notifications_page.dart';

/// Фоновый обработчик FCM. Должен быть top-level: выполняется в отдельном
/// изоляте, когда приложение свёрнуто или закрыто. Уведомление с
/// notification-payload система показывает сама, здесь только инициализация
/// Firebase, чтобы плагин мог обработать сообщение.
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  try {
    await Firebase.initializeApp();
  } catch (error, stackTrace) {
    log(
      'Push: background Firebase init failed',
      error: error,
      stackTrace: stackTrace,
    );
  }
}

/// Push-уведомления (FCM) со стороны приложения.
///
/// Firebase инициализируется без options — из нативных конфигов
/// (google-services.json / GoogleService-Info.plist), поэтому код работает
/// и до, и после `flutterfire configure`.
///
/// Эндпоинта токенов на бэке пока нет: отправка/удаление токена тихо
/// переживают 404 и ошибки сети и не ломают вход, выход и старт.
final class PushNotificationService {
  PushNotificationService._();

  static final PushNotificationService instance = PushNotificationService._();

  static const String _channelId = 'grodno_notifications';
  static const String _channelName = 'Уведомления';
  static const String _channelDescription =
      'Уведомления Гродноавтосервиса: заявки, акции и бонусы';

  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  GlobalKey<NavigatorState>? _navigatorKey;
  Future<void>? _initializing;
  bool _firebaseReady = false;
  bool _hasAuthenticatedSession = false;
  String? _currentToken;
  String? _lastSentToken;

  /// Инициализация при старте приложения. Не блокирует старт и не падает
  /// при сбое Firebase: пуши просто не будут работать до следующего запуска.
  Future<void> initialize({required GlobalKey<NavigatorState> navigatorKey}) {
    _navigatorKey = navigatorKey;
    return _initializing ??= _initialize();
  }

  Future<void> _initialize() async {
    try {
      await Firebase.initializeApp();
      _firebaseReady = true;
    } catch (error, stackTrace) {
      log('Push: Firebase init failed', error: error, stackTrace: stackTrace);
    }

    try {
      await _initializeLocalNotifications();
    } catch (error, stackTrace) {
      log(
        'Push: local notifications init failed',
        error: error,
        stackTrace: stackTrace,
      );
    }

    if (!_firebaseReady) return;

    try {
      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
      // Foreground показываем сами локальным уведомлением, поэтому
      // системный показ на iOS отключаем, чтобы не было дублей.
      await FirebaseMessaging.instance
          .setForegroundNotificationPresentationOptions(
            alert: false,
            badge: false,
            sound: false,
          );
      FirebaseMessaging.onMessage.listen(_showForegroundNotification);
      FirebaseMessaging.onMessageOpenedApp.listen(
        (message) => unawaited(_openFromData(message.data)),
      );
      FirebaseMessaging.instance.onTokenRefresh.listen((token) {
        _currentToken = token;
        if (_hasAuthenticatedSession) {
          unawaited(_sendToken(token));
        }
      });

      final initialMessage = await FirebaseMessaging.instance
          .getInitialMessage();
      if (initialMessage != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          unawaited(_openFromData(initialMessage.data));
        });
      }
    } catch (error, stackTrace) {
      log('Push: FCM setup failed', error: error, stackTrace: stackTrace);
    }
  }

  Future<void> _initializeLocalNotifications() async {
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    // Разрешение запрашиваем позже, при авторизации, а не на холодном старте.
    const darwinSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    const settings = InitializationSettings(
      android: androidSettings,
      iOS: darwinSettings,
    );
    await _localNotifications.initialize(
      settings,
      onDidReceiveNotificationResponse: (response) {
        unawaited(_openFromPayload(response.payload));
      },
    );
    await _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(
          const AndroidNotificationChannel(
            _channelId,
            _channelName,
            description: _channelDescription,
            importance: Importance.high,
          ),
        );
  }

  /// Вызывать после успешного входа/регистрации и при checkAuth=authenticated:
  /// запрашивает разрешение и отправляет актуальный токен на сервер.
  Future<void> syncToken() async {
    _hasAuthenticatedSession = true;
    try {
      final navigatorKey = _navigatorKey;
      if (navigatorKey != null) {
        await initialize(navigatorKey: navigatorKey);
      }
      if (!_firebaseReady) return;

      await FirebaseMessaging.instance.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );
      final token = await FirebaseMessaging.instance.getToken();
      if (token == null || token.isEmpty) return;
      _currentToken = token;
      await _sendToken(token);
    } catch (error, stackTrace) {
      // Нет APNs-ключа, нет сети, нет разрешения — не повод ломать вход.
      log('Push: token sync failed', error: error, stackTrace: stackTrace);
    }
  }

  /// Вызывать при выходе ДО удаления JWT: сервер должен забыть токен
  /// этого устройства для текущего пользователя.
  Future<void> unregisterToken() async {
    _hasAuthenticatedSession = false;
    try {
      if (!_firebaseReady) return;
      final token =
          _currentToken ?? await FirebaseMessaging.instance.getToken();
      if (token == null || token.isEmpty) return;
      await ApiClient()
          .request(
            endpoint: ApiUrlsConstant.pushToken,
            method: HttpMethodsEnum.delete,
            body: {'push_token': token, 'platform': _platformName},
            requiresAuth: true,
          )
          .timeout(const Duration(seconds: 5));
      _lastSentToken = null;
    } catch (error, stackTrace) {
      // Эндпоинта на бэке пока нет (404) — выход из аккаунта не блокируем.
      log(
        'Push: token unregister failed',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  Future<void> _sendToken(String token) async {
    if (token == _lastSentToken) return;
    try {
      await ApiClient().request(
        endpoint: ApiUrlsConstant.pushToken,
        method: HttpMethodsEnum.post,
        body: {'push_token': token, 'platform': _platformName},
        requiresAuth: true,
      );
      _lastSentToken = token;
    } catch (error, stackTrace) {
      // Эндпоинта на бэке пока нет (404): токен отправим при следующем
      // входе/обновлении, когда серверная часть появится.
      log('Push: token send failed', error: error, stackTrace: stackTrace);
    }
  }

  String get _platformName => switch (defaultTargetPlatform) {
    TargetPlatform.iOS => 'ios',
    TargetPlatform.android => 'android',
    _ => defaultTargetPlatform.name,
  };

  Future<void> _showForegroundNotification(RemoteMessage message) async {
    try {
      final title =
          message.notification?.title ?? message.data['title']?.toString();
      final body =
          message.notification?.body ??
          message.data['body']?.toString() ??
          message.data['message']?.toString();
      if ((title == null || title.isEmpty) && (body == null || body.isEmpty)) {
        return;
      }
      final id = message.hashCode & 0x7fffffff;
      await _localNotifications.show(
        id == 0 ? 1 : id,
        title,
        body,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            _channelId,
            _channelName,
            channelDescription: _channelDescription,
            importance: Importance.high,
            priority: Priority.high,
            icon: '@mipmap/ic_launcher',
          ),
          iOS: DarwinNotificationDetails(
            presentAlert: true,
            presentBadge: true,
            presentSound: true,
          ),
        ),
        payload: jsonEncode(
          message.data.map((key, value) => MapEntry(key, value.toString())),
        ),
      );
    } catch (error, stackTrace) {
      log(
        'Push: foreground notification failed',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  Future<void> _openFromPayload(String? payload) async {
    if (payload == null || payload.isEmpty) {
      await _openFromData(const {});
      return;
    }
    try {
      final decoded = jsonDecode(payload);
      if (decoded is Map) {
        await _openFromData(
          decoded.map((key, value) => MapEntry(key.toString(), value)),
        );
        return;
      }
    } catch (error, stackTrace) {
      log('Push: bad local payload', error: error, stackTrace: stackTrace);
    }
    await _openFromData(const {});
  }

  /// Тап по пушу: по data id открываем детали уведомления, без id или при
  /// ошибке загрузки — список уведомлений. На push без data не падаем.
  Future<void> _openFromData(Map<String, dynamic> data) async {
    try {
      final navigator = await _waitForNavigator();
      if (navigator == null) return;
      await _waitForAuthCheck(navigator.context);

      final id = _notificationIdFromData(data);
      if (id != null) {
        final repository = NotificationRepositoryImpl(
          remoteDataSource: NotificationRemoteDataSourceImpl(
            apiClient: ApiClient(),
          ),
        );
        final result = await repository.getNotification(id: id);
        var opened = false;
        result.when(
          success: (notification) {
            opened = true;
            unawaited(repository.markNotificationRead(id: id));
            navigator.push<void>(
              MaterialPageRoute<void>(
                builder: (_) =>
                    NotificationDetailsPage(notification: notification),
              ),
            );
          },
          failure: (_) {},
        );
        if (opened) return;
      }
      navigator.push<void>(
        MaterialPageRoute<void>(builder: (_) => const NotificationsPage()),
      );
    } catch (error, stackTrace) {
      log('Push: open from push failed', error: error, stackTrace: stackTrace);
    }
  }

  int? _notificationIdFromData(Map<String, dynamic> data) {
    for (final key in const ['notification_id', 'notificationId', 'id']) {
      final value = data[key];
      if (value is int) return value;
      final parsed = int.tryParse(value?.toString() ?? '');
      if (parsed != null) return parsed;
    }
    return null;
  }

  Future<NavigatorState?> _waitForNavigator() async {
    for (var attempt = 0; attempt < 20; attempt++) {
      final navigator = _navigatorKey?.currentState;
      if (navigator != null && navigator.mounted) return navigator;
      await Future<void>.delayed(const Duration(milliseconds: 250));
    }
    return null;
  }

  /// При запуске из закрытого состояния checkAuth может ещё идти: ждём,
  /// чтобы не показать гостевой экран авторизованному пользователю.
  Future<void> _waitForAuthCheck(BuildContext context) async {
    for (var attempt = 0; attempt < 20; attempt++) {
      if (!context.mounted) return;
      final isLoading = context.read<SmsAuthBloc>().state.maybeWhen(
        loading: () => true,
        orElse: () => false,
      );
      if (!isLoading) return;
      await Future<void>.delayed(const Duration(milliseconds: 250));
    }
  }
}
