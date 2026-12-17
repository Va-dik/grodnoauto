// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'info_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InfoItemDto _$InfoItemDtoFromJson(Map<String, dynamic> json) => _InfoItemDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  slug: json['slug'] as String,
  description: json['description'] as String?,
  shortDescription: json['short_description'] as String?,
  image: json['image'] as String?,
  constructorPageLink: json['constructor_page_link'] as String?,
  createdAt: _dateTimeFromJson(json['created_at']),
);

Map<String, dynamic> _$InfoItemDtoToJson(_InfoItemDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'slug': instance.slug,
      'description': instance.description,
      'short_description': instance.shortDescription,
      'image': instance.image,
      'constructor_page_link': instance.constructorPageLink,
      'created_at': instance.createdAt?.toIso8601String(),
    };

_InfoListResponseDto _$InfoListResponseDtoFromJson(Map<String, dynamic> json) =>
    _InfoListResponseDto(
      success: json['success'] as bool,
      data: json['data'] == null
          ? null
          : InfoListDataDto.fromJson(json['data'] as Map<String, dynamic>),
      message: json['message'] as String?,
    );

Map<String, dynamic> _$InfoListResponseDtoToJson(
  _InfoListResponseDto instance,
) => <String, dynamic>{
  'success': instance.success,
  'data': instance.data,
  'message': instance.message,
};

_InfoListDataDto _$InfoListDataDtoFromJson(Map<String, dynamic> json) =>
    _InfoListDataDto(
      discounts:
          (json['discounts'] as List<dynamic>?)
              ?.map((e) => InfoItemDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      news:
          (json['news'] as List<dynamic>?)
              ?.map((e) => InfoItemDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$InfoListDataDtoToJson(_InfoListDataDto instance) =>
    <String, dynamic>{'discounts': instance.discounts, 'news': instance.news};

_InfoDetailResponseDto _$InfoDetailResponseDtoFromJson(
  Map<String, dynamic> json,
) => _InfoDetailResponseDto(
  success: json['success'] as bool,
  data: json['data'] == null
      ? null
      : InfoDetailDataDto.fromJson(json['data'] as Map<String, dynamic>),
  message: json['message'] as String?,
);

Map<String, dynamic> _$InfoDetailResponseDtoToJson(
  _InfoDetailResponseDto instance,
) => <String, dynamic>{
  'success': instance.success,
  'data': instance.data,
  'message': instance.message,
};

_InfoDetailDataDto _$InfoDetailDataDtoFromJson(Map<String, dynamic> json) =>
    _InfoDetailDataDto(
      type: json['type'] as String,
      item: json['item'] as Map<String, dynamic>,
    );

Map<String, dynamic> _$InfoDetailDataDtoToJson(_InfoDetailDataDto instance) =>
    <String, dynamic>{'type': instance.type, 'item': instance.item};
