import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification.freezed.dart';

@freezed
sealed class Notification with _$Notification {
  const factory Notification({
    required int id,
    String? title,
    String? message,
    String? type,
    required bool isRead,
    required String createdAt,
    String? image,
    String? linkUrl,
  }) = _Notification;
}
