// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'change_profile_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChangeProfileRequestDto _$ChangeProfileRequestDtoFromJson(
  Map<String, dynamic> json,
) => _ChangeProfileRequestDto(
  type: json['type'] as String,
  name: json['name'] as String?,
  firstName: json['first_name'] as String?,
  middleName: json['middle_name'] as String?,
  email: json['email'] as String?,
);

Map<String, dynamic> _$ChangeProfileRequestDtoToJson(
  _ChangeProfileRequestDto instance,
) => <String, dynamic>{
  'type': instance.type,
  'name': ?instance.name,
  'first_name': ?instance.firstName,
  'middle_name': ?instance.middleName,
  'email': ?instance.email,
};
