part of 'notifications_bloc.dart';

@freezed
sealed class NotificationsEvent with _$NotificationsEvent {
  const factory NotificationsEvent.load() = _Load;
  const factory NotificationsEvent.refresh() = _Refresh;

  /// Тихое перечитывание по событию Pusher: без loading,
  /// при ошибке текущий список остаётся на экране.
  const factory NotificationsEvent.silentRefresh() = _SilentRefresh;
  const factory NotificationsEvent.loadMore() = _LoadMore;
  const factory NotificationsEvent.openNotification(int id) = _OpenNotification;
  const factory NotificationsEvent.clearSelection() = _ClearSelection;
  const factory NotificationsEvent.markRead(int id) = _MarkRead;
  const factory NotificationsEvent.markAllRead() = _MarkAllRead;
  const factory NotificationsEvent.deleteNotification(int id) =
      _DeleteNotification;
  const factory NotificationsEvent.deleteAll() = _DeleteAll;
}
