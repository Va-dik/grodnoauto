// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProfileResponseDto _$ProfileResponseDtoFromJson(Map<String, dynamic> json) =>
    _ProfileResponseDto(
      success: json['success'] as bool?,
      data: json['data'] == null
          ? null
          : ProfileDataDto.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ProfileResponseDtoToJson(_ProfileResponseDto instance) =>
    <String, dynamic>{'success': instance.success, 'data': instance.data};

_ProfileDataDto _$ProfileDataDtoFromJson(Map<String, dynamic> json) =>
    _ProfileDataDto(
      user: json['user'] == null
          ? null
          : ProfileDto.fromJson(json['user'] as Map<String, dynamic>),
      counts: json['counts'] == null
          ? null
          : ProfileCountsDto.fromJson(json['counts'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ProfileDataDtoToJson(_ProfileDataDto instance) =>
    <String, dynamic>{'user': instance.user, 'counts': instance.counts};

_ProfileActionResponseDto _$ProfileActionResponseDtoFromJson(
  Map<String, dynamic> json,
) => _ProfileActionResponseDto(
  success: json['success'] as bool?,
  message: json['message'] as String?,
  data: json['data'] == null
      ? null
      : ProfileActionDataDto.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ProfileActionResponseDtoToJson(
  _ProfileActionResponseDto instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'data': instance.data,
};

_ProfileActionDataDto _$ProfileActionDataDtoFromJson(
  Map<String, dynamic> json,
) => _ProfileActionDataDto(
  url: json['url'] as String?,
  field: json['field'] as String?,
  value: json['value'],
);

Map<String, dynamic> _$ProfileActionDataDtoToJson(
  _ProfileActionDataDto instance,
) => <String, dynamic>{
  'url': instance.url,
  'field': instance.field,
  'value': instance.value,
};
