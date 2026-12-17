// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NotificationDto _$NotificationDtoFromJson(Map<String, dynamic> json) =>
    _NotificationDto(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String?,
      message: json['message'] as String?,
      type: json['type'] as String?,
      isRead: json['is_read'] == null ? false : _readFromJson(json['is_read']),
      createdAt: json['created_at'] as String,
      image: json['image'] as String?,
      link: json['link'] == null
          ? null
          : NotificationLinkDto.fromJson(json['link'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$NotificationDtoToJson(_NotificationDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'message': instance.message,
      'type': instance.type,
      'is_read': instance.isRead,
      'created_at': instance.createdAt,
      'image': instance.image,
      'link': instance.link,
    };

_NotificationLinkDto _$NotificationLinkDtoFromJson(Map<String, dynamic> json) =>
    _NotificationLinkDto(
      type: json['type'] as String?,
      target: json['target'] as String?,
      url: json['url'] as String?,
    );

Map<String, dynamic> _$NotificationLinkDtoToJson(
  _NotificationLinkDto instance,
) => <String, dynamic>{
  'type': instance.type,
  'target': instance.target,
  'url': instance.url,
};

_NotificationListResponseDto _$NotificationListResponseDtoFromJson(
  Map<String, dynamic> json,
) => _NotificationListResponseDto(
  status: json['status'] as String,
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => NotificationDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  meta: json['meta'] == null
      ? null
      : NotificationPaginationDto.fromJson(
          json['meta'] as Map<String, dynamic>,
        ),
  unreadCount: (json['unread_count'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$NotificationListResponseDtoToJson(
  _NotificationListResponseDto instance,
) => <String, dynamic>{
  'status': instance.status,
  'data': instance.data,
  'meta': instance.meta,
  'unread_count': instance.unreadCount,
};

_NotificationResponseDto _$NotificationResponseDtoFromJson(
  Map<String, dynamic> json,
) => _NotificationResponseDto(
  status: json['status'] as String,
  data: json['data'] == null
      ? null
      : NotificationDto.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$NotificationResponseDtoToJson(
  _NotificationResponseDto instance,
) => <String, dynamic>{'status': instance.status, 'data': instance.data};

_NotificationActionResponseDto _$NotificationActionResponseDtoFromJson(
  Map<String, dynamic> json,
) => _NotificationActionResponseDto(
  status: json['status'] as String,
  message: json['message'] as String?,
);

Map<String, dynamic> _$NotificationActionResponseDtoToJson(
  _NotificationActionResponseDto instance,
) => <String, dynamic>{'status': instance.status, 'message': instance.message};

_NotificationPaginationDto _$NotificationPaginationDtoFromJson(
  Map<String, dynamic> json,
) => _NotificationPaginationDto(
  currentPage: (json['current_page'] as num?)?.toInt() ?? 1,
  lastPage: (json['last_page'] as num?)?.toInt() ?? 1,
  perPage: (json['per_page'] as num?)?.toInt() ?? 20,
  total: (json['total'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$NotificationPaginationDtoToJson(
  _NotificationPaginationDto instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};
