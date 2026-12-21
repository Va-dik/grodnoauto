import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/notifications/domain/entities/notification.dart';
import 'package:grodno_sto/src/features/notifications/domain/entities/notification_page.dart';
import 'package:grodno_sto/src/features/notifications/domain/repositories/notification_repository.dart';

part 'notifications_event.dart';
part 'notifications_state.dart';
part 'notifications_bloc.freezed.dart';

class NotificationsBloc extends Bloc<NotificationsEvent, NotificationsState> {
  NotificationsBloc({required this.repository})
    : super(const NotificationsState.initial()) {
    on<NotificationsEvent>((event, emit) async {
      switch (event) {
        case _Load():
        case _Refresh():
          await _load(emit);
        case _SilentRefresh():
          await _silentRefresh(emit);
        case _LoadMore():
          await _loadMore(emit);
        case _OpenNotification(:final id):
          await _openNotification(id, emit);
        case _ClearSelection():
          _clearSelection(emit);
        case _MarkRead(:final id):
          await _markRead(id, emit);
        case _MarkAllRead():
          await _markAllRead(emit);
        case _DeleteNotification(:final id):
          await _deleteNotification(id, emit);
        case _DeleteAll():
          await _deleteAll(emit);
      }
    });
  }

  static const _perPage = 20;
  final NotificationRepository repository;

  bool _silentRefreshing = false;
  bool _silentRefreshQueued = false;

  Future<void> _load(Emitter<NotificationsState> emit) async {
    emit(const NotificationsState.loading());
    final result = await repository.getNotifications(
      page: 1,
      perPage: _perPage,
    );
    result.when(
      success: (page) => emit(NotificationsState.ready(page: page)),
      failure: (message) => emit(NotificationsState.error(message)),
    );
  }

  Future<void> _silentRefresh(Emitter<NotificationsState> emit) async {
    if (_currentPage == null) return;
    if (_silentRefreshing) {
      _silentRefreshQueued = true;
      return;
    }
    _silentRefreshing = true;
    try {
      do {
        _silentRefreshQueued = false;
        final current = _currentPage;
        if (current == null || current.isBusy || current.isLoadingMore) {
          return;
        }
        // Перечитываем столько, сколько уже показано, чтобы подгруженные
        // страницы не схлопнулись обратно к первым двадцати.
        final shown = current.page.notifications.length;
        final result = await repository.getNotifications(
          page: 1,
          perPage: shown > _perPage ? shown : _perPage,
        );
        final latest = _currentPage;
        if (latest == null || latest.isBusy) return;
        result.when(
          success: (page) => emit(
            NotificationsState.ready(
              page: page,
              selectedNotification: latest.selectedNotification,
            ),
          ),
          failure: (_) {},
        );
      } while (_silentRefreshQueued);
    } finally {
      _silentRefreshing = false;
    }
  }

  Future<void> _loadMore(Emitter<NotificationsState> emit) async {
    final current = _currentPage;
    if (current == null ||
        current.isLoadingMore ||
        current.isBusy ||
        current.page.currentPage >= current.page.lastPage) {
      return;
    }
    emit(NotificationsState.ready(page: current.page, isLoadingMore: true));
    final result = await repository.getNotifications(
      page: current.page.currentPage + 1,
      perPage: _perPage,
    );
    result.when(
      success: (nextPage) => emit(
        NotificationsState.ready(
          page: nextPage.copyWith(
            notifications: [
              ...current.page.notifications,
              ...nextPage.notifications,
            ],
          ),
        ),
      ),
      failure: (message) =>
          emit(NotificationsState.ready(page: current.page, message: message)),
    );
  }

  Future<void> _openNotification(
    int id,
    Emitter<NotificationsState> emit,
  ) async {
    final current = _currentPage;
    if (current == null || current.isBusy) return;
    emit(NotificationsState.ready(page: current.page, isBusy: true));
    final result = await repository.getNotification(id: id);
    result.when(
      success: (notification) {
        final page = _updateNotification(
          current.page,
          notification,
          decrementUnread: true,
        );
        emit(
          NotificationsState.ready(
            page: page,
            selectedNotification: notification,
          ),
        );
      },
      failure: (message) =>
          emit(NotificationsState.ready(page: current.page, message: message)),
    );
  }

  void _clearSelection(Emitter<NotificationsState> emit) {
    final current = _currentPage;
    if (current == null) return;
    emit(NotificationsState.ready(page: current.page));
  }

  Future<void> _markRead(int id, Emitter<NotificationsState> emit) async {
    final current = _currentPage;
    final notification = _findNotification(id);
    if (current == null || notification == null || notification.isRead) return;
    emit(NotificationsState.ready(page: current.page, isBusy: true));
    final result = await repository.markNotificationRead(id: id);
    result.when(
      success: (_) => emit(
        NotificationsState.ready(
          page: _updateNotification(
            current.page,
            notification.copyWith(isRead: true),
            decrementUnread: true,
          ),
          message: 'Уведомление отмечено прочитанным.',
        ),
      ),
      failure: (message) =>
          emit(NotificationsState.ready(page: current.page, message: message)),
    );
  }

  Future<void> _markAllRead(Emitter<NotificationsState> emit) async {
    final current = _currentPage;
    if (current == null || current.isBusy || current.page.unreadCount == 0) {
      return;
    }
    emit(NotificationsState.ready(page: current.page, isBusy: true));
    final result = await repository.markAllNotificationsRead();
    result.when(
      success: (_) => emit(
        NotificationsState.ready(
          page: current.page.copyWith(
            notifications: current.page.notifications
                .map((item) => item.copyWith(isRead: true))
                .toList(),
            unreadCount: 0,
          ),
          message: 'Все уведомления отмечены прочитанными.',
        ),
      ),
      failure: (message) =>
          emit(NotificationsState.ready(page: current.page, message: message)),
    );
  }

  Future<void> _deleteNotification(
    int id,
    Emitter<NotificationsState> emit,
  ) async {
    final current = _currentPage;
    final notification = _findNotification(id);
    if (current == null || notification == null || current.isBusy) return;
    emit(NotificationsState.ready(page: current.page, isBusy: true));
    final result = await repository.deleteNotification(id: id);
    result.when(
      success: (_) => emit(
        NotificationsState.ready(
          page: current.page.copyWith(
            notifications: current.page.notifications
                .where((item) => item.id != id)
                .toList(),
            unreadCount: notification.isRead
                ? current.page.unreadCount
                : (current.page.unreadCount - 1).clamp(0, 1 << 31),
          ),
          message: 'Уведомление удалено.',
        ),
      ),
      failure: (message) =>
          emit(NotificationsState.ready(page: current.page, message: message)),
    );
  }

  Future<void> _deleteAll(Emitter<NotificationsState> emit) async {
    final current = _currentPage;
    if (current == null || current.isBusy) return;
    emit(NotificationsState.ready(page: current.page, isBusy: true));
    final result = await repository.deleteAllNotifications();
    result.when(
      success: (_) => emit(
        NotificationsState.ready(
          page: current.page.copyWith(
            notifications: const [],
            currentPage: 1,
            lastPage: 1,
            unreadCount: 0,
          ),
          message: 'Уведомления удалены.',
        ),
      ),
      failure: (message) =>
          emit(NotificationsState.ready(page: current.page, message: message)),
    );
  }

  _Ready? get _currentPage => state.mapOrNull(ready: (ready) => ready);

  Notification? _findNotification(int id) {
    final current = _currentPage;
    if (current == null) return null;
    for (final notification in current.page.notifications) {
      if (notification.id == id) return notification;
    }
    return null;
  }

  NotificationPage _updateNotification(
    NotificationPage page,
    Notification updated, {
    bool decrementUnread = false,
  }) {
    final original = page.notifications.where((item) => item.id == updated.id);
    final wasUnread = original.isNotEmpty && !original.first.isRead;
    return page.copyWith(
      notifications: page.notifications
          .map((item) => item.id == updated.id ? updated : item)
          .toList(),
      unreadCount: decrementUnread && wasUnread
          ? (page.unreadCount - 1).clamp(0, 1 << 31)
          : page.unreadCount,
    );
  }
}
