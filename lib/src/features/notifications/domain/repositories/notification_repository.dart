import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/notifications/domain/entities/notification.dart';
import 'package:grodno_sto/src/features/notifications/domain/entities/notification_page.dart';

abstract interface class NotificationRepository {
  Future<Result<NotificationPage>> getNotifications({
    required int page,
    required int perPage,
  });

  Future<Result<Notification>> getNotification({required int id});

  Future<Result<bool>> markNotificationRead({required int id});

  Future<Result<bool>> markAllNotificationsRead();

  Future<Result<bool>> deleteNotification({required int id});

  Future<Result<bool>> deleteAllNotifications();
}
