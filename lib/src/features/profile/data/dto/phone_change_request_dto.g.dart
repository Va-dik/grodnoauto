// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'phone_change_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PhoneChangeRequestDto _$PhoneChangeRequestDtoFromJson(
  Map<String, dynamic> json,
) => _PhoneChangeRequestDto(
  type: json['type'] as String,
  phone: json['phone'] as String?,
  code: json['code'] as String?,
);

Map<String, dynamic> _$PhoneChangeRequestDtoToJson(
  _PhoneChangeRequestDto instance,
) => <String, dynamic>{
  'type': instance.type,
  'phone': ?instance.phone,
  'code': ?instance.code,
};
