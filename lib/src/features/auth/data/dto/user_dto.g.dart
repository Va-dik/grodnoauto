// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserDto _$UserDtoFromJson(Map<String, dynamic> json) => _UserDto(
  id: (json['id'] as num).toInt(),
  lastName: json['name'] as String,
  firstName: json['first_name'] as String,
  middleName: json['otchestvo'] as String?,
  apiMiddleName: json['middle_name'] as String?,
  phone: json['phone'] as String,
  email: json['email'] as String?,
  birthDate: json['birthdate'] as String?,
  gender: json['gender'] as String?,
  country: json['country'] as String?,
  role: json['role'] as String?,
  image: json['image'] as String?,
  bonusBalance: _stringFromApi(json['bonus_balance']),
  consent1: json['consent1'] == null ? false : _boolFromApi(json['consent1']),
  consent2: json['consent2'] == null ? false : _boolFromApi(json['consent2']),
  consent3: json['consent3'] == null ? false : _boolFromApi(json['consent3']),
);

Map<String, dynamic> _$UserDtoToJson(_UserDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.lastName,
  'first_name': instance.firstName,
  'otchestvo': instance.middleName,
  'middle_name': instance.apiMiddleName,
  'phone': instance.phone,
  'email': instance.email,
  'birthdate': instance.birthDate,
  'gender': instance.gender,
  'country': instance.country,
  'role': instance.role,
  'image': instance.image,
  'bonus_balance': instance.bonusBalance,
  'consent1': _boolToApi(instance.consent1),
  'consent2': _boolToApi(instance.consent2),
  'consent3': _boolToApi(instance.consent3),
};
