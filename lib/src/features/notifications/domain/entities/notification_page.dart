import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/features/notifications/domain/entities/notification.dart';

part 'notification_page.freezed.dart';

@freezed
sealed class NotificationPage with _$NotificationPage {
  const factory NotificationPage({
    required List<Notification> notifications,
    required int currentPage,
    required int lastPage,
    required int unreadCount,
  }) = _NotificationPage;
}
