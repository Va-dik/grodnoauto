import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/api_client/enum/http_method_enum.dart';

/// Счётчики меню профиля: непрочитанные ответы админа по заявкам,
/// непрочитанные уведомления и их сумма.
///
/// Источник правды — `GET profile/requests-counters`. Обновляется при
/// входе, по событиям Pusher, после переподключения и после действий,
/// меняющих прочитанность (открытие чата заявки, уведомления).
class ProfileCounters {
  const ProfileCounters({
    this.ticketsCount = 0,
    this.notificationsCount = 0,
    this.totalCount = 0,
  });

  final int ticketsCount;
  final int notificationsCount;
  final int totalCount;

  @override
  bool operator ==(Object other) =>
      other is ProfileCounters &&
      other.ticketsCount == ticketsCount &&
      other.notificationsCount == notificationsCount &&
      other.totalCount == totalCount;

  @override
  int get hashCode =>
      Object.hash(ticketsCount, notificationsCount, totalCount);
}

class ProfileCountersCubit extends Cubit<ProfileCounters> {
  ProfileCountersCubit({ApiClient? apiClient})
    : _apiClient = apiClient ?? ApiClient(),
      super(const ProfileCounters());

  final ApiClient _apiClient;

  bool _refreshInFlight = false;
  bool _refreshQueued = false;

  /// Перечитать счётчики с сервера. Параллельные вызовы склеиваются:
  /// если запрос уже идёт, после него выполнится ещё один — чтобы
  /// цифра не осталась устаревшей из-за гонки событий.
  Future<void> refresh() async {
    if (_refreshInFlight) {
      _refreshQueued = true;
      return;
    }
    _refreshInFlight = true;
    try {
      do {
        _refreshQueued = false;
        await _fetch();
      } while (_refreshQueued && !isClosed);
    } finally {
      _refreshInFlight = false;
    }
  }

  Future<void> _fetch() async {
    try {
      final response = await _apiClient.request(
        endpoint: ApiUrlsConstant.profileRequestsCounters,
        method: HttpMethodsEnum.get,
        requiresAuth: true,
      );
      final data = response.data;
      if (data is! Map) return;
      final counters = data['data'];
      if (counters is! Map) return;
      final tickets = _asInt(counters['tickets_count']);
      final notifications = _asInt(counters['notifications_count']);
      final total = counters['total_count'] == null
          ? tickets + notifications
          : _asInt(counters['total_count']);
      if (!isClosed) {
        emit(
          ProfileCounters(
            ticketsCount: tickets,
            notificationsCount: notifications,
            totalCount: total,
          ),
        );
      }
    } catch (error, stackTrace) {
      // Счётчик — не критичный экран: при сбое оставляем прежнюю цифру,
      // следующее событие или действие перечитает её снова.
      log('Failed to load profile counters', error: error, stackTrace: stackTrace);
    }
  }

  void reset() {
    if (!isClosed) emit(const ProfileCounters());
  }

  static int _asInt(Object? value) => switch (value) {
    final int number => number,
    final num number => number.toInt(),
    final String text => int.tryParse(text) ?? 0,
    _ => 0,
  };
}
