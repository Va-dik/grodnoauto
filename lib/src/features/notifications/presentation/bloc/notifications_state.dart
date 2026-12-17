part of 'notifications_bloc.dart';

@freezed
sealed class NotificationsState with _$NotificationsState {
  const factory NotificationsState.initial() = _Initial;
  const factory NotificationsState.loading() = _Loading;
  const factory NotificationsState.error(String message) = _Error;
  const factory NotificationsState.ready({
    required NotificationPage page,
    @Default(false) bool isLoadingMore,
    @Default(false) bool isBusy,
    String? message,
    Notification? selectedNotification,
  }) = _Ready;
}
