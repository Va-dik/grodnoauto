// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderDto _$OrderDtoFromJson(Map<String, dynamic> json) => _OrderDto(
  id: (json['id'] as num).toInt(),
  number: (json['number'] as num?)?.toInt(),
  name: json['name'] as String? ?? '',
  phone: json['phone'] as String?,
  status: json['status'] as String?,
  type: (json['type'] as num?)?.toInt() ?? 0,
  description: json['description'] as String?,
  media: json['media'] == null ? const [] : _mediaFromJson(json['media']),
  car: json['car'] == null
      ? null
      : OrderCarDto.fromJson(json['car'] as Map<String, dynamic>),
  comments: json['comments'] == null
      ? const []
      : _commentsFromJson(json['comments']),
  createdAt: json['created_at'] as String?,
  unreadAdminCommentsCount:
      (json['unread_admin_comments_count'] as num?)?.toInt() ?? 0,
  lastActivityAt: json['last_activity_at'] as String?,
);

Map<String, dynamic> _$OrderDtoToJson(_OrderDto instance) => <String, dynamic>{
  'id': instance.id,
  'number': instance.number,
  'name': instance.name,
  'phone': instance.phone,
  'status': instance.status,
  'type': instance.type,
  'description': instance.description,
  'media': instance.media,
  'car': instance.car,
  'comments': instance.comments,
  'created_at': instance.createdAt,
  'unread_admin_comments_count': instance.unreadAdminCommentsCount,
  'last_activity_at': instance.lastActivityAt,
};

_OrderCarDto _$OrderCarDtoFromJson(Map<String, dynamic> json) => _OrderCarDto(
  brand: json['brand'] as String?,
  model: json['model'] as String?,
  year: (json['year'] as num?)?.toInt(),
  vin: json['vin'] as String?,
);

Map<String, dynamic> _$OrderCarDtoToJson(_OrderCarDto instance) =>
    <String, dynamic>{
      'brand': instance.brand,
      'model': instance.model,
      'year': instance.year,
      'vin': instance.vin,
    };

_OrderCommentDto _$OrderCommentDtoFromJson(Map<String, dynamic> json) =>
    _OrderCommentDto(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String?,
      message: json['message'] as String? ?? '',
      type: json['type'] as String? ?? '',
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$OrderCommentDtoToJson(_OrderCommentDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'message': instance.message,
      'type': instance.type,
      'created_at': instance.createdAt,
    };
