import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/features/notifications/domain/entities/notification.dart';

part 'notification_dto.freezed.dart';
part 'notification_dto.g.dart';

bool _readFromJson(Object? value) =>
    value == true || value == 1 || value == '1' || value == 'true';

@freezed
sealed class NotificationDto with _$NotificationDto {
  const factory NotificationDto({
    required int id,
    String? title,
    String? message,
    String? type,
    @JsonKey(name: 'is_read', fromJson: _readFromJson)
    @Default(false)
    bool isRead,
    @JsonKey(name: 'created_at') required String createdAt,
    String? image,
    NotificationLinkDto? link,
  }) = _NotificationDto;

  factory NotificationDto.fromJson(Map<String, dynamic> json) =>
      _$NotificationDtoFromJson(json);
}

@freezed
sealed class NotificationLinkDto with _$NotificationLinkDto {
  const factory NotificationLinkDto({String? type, String? target, String? url}) =
      _NotificationLinkDto;

  factory NotificationLinkDto.fromJson(Map<String, dynamic> json) =>
      _$NotificationLinkDtoFromJson(json);
}

@freezed
sealed class NotificationListResponseDto with _$NotificationListResponseDto {
  const factory NotificationListResponseDto({
    required String status,
    @Default([]) List<NotificationDto> data,
    NotificationPaginationDto? meta,
    @JsonKey(name: 'unread_count') @Default(0) int unreadCount,
  }) = _NotificationListResponseDto;

  factory NotificationListResponseDto.fromJson(Map<String, dynamic> json) =>
      _$NotificationListResponseDtoFromJson(json);
}

@freezed
sealed class NotificationResponseDto with _$NotificationResponseDto {
  const factory NotificationResponseDto({
    required String status,
    NotificationDto? data,
  }) = _NotificationResponseDto;

  factory NotificationResponseDto.fromJson(Map<String, dynamic> json) =>
      _$NotificationResponseDtoFromJson(json);
}

@freezed
sealed class NotificationActionResponseDto
    with _$NotificationActionResponseDto {
  const factory NotificationActionResponseDto({
    required String status,
    String? message,
  }) = _NotificationActionResponseDto;

  factory NotificationActionResponseDto.fromJson(Map<String, dynamic> json) =>
      _$NotificationActionResponseDtoFromJson(json);
}

@freezed
sealed class NotificationPaginationDto with _$NotificationPaginationDto {
  const factory NotificationPaginationDto({
    @JsonKey(name: 'current_page') @Default(1) int currentPage,
    @JsonKey(name: 'last_page') @Default(1) int lastPage,
    @JsonKey(name: 'per_page') @Default(20) int perPage,
    @Default(0) int total,
  }) = _NotificationPaginationDto;

  factory NotificationPaginationDto.fromJson(Map<String, dynamic> json) =>
      _$NotificationPaginationDtoFromJson(json);
}

extension NotificationDtoMapper on NotificationDto {
  Notification toEntity() => Notification(
    id: id,
    title: title,
    message: message,
    type: type,
    isRead: isRead,
    createdAt: createdAt,
    image: image,
    linkUrl: link?.url,
  );
}
