// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LoginRequestDto _$LoginRequestDtoFromJson(Map<String, dynamic> json) =>
    _LoginRequestDto(phone: json['phone'] as String);

Map<String, dynamic> _$LoginRequestDtoToJson(_LoginRequestDto instance) =>
    <String, dynamic>{'phone': instance.phone};

_RegisterRequestDto _$RegisterRequestDtoFromJson(Map<String, dynamic> json) =>
    _RegisterRequestDto(
      phone: json['phone'] as String,
      lastName: json['lastName'] as String,
      firstName: json['firstName'] as String,
      middleName: json['middleName'] as String?,
      birthDate: json['birthDate'] as String?,
      email: json['email'] as String?,
      consent1: json['consent1'] as bool?,
      consent2: json['consent2'] as bool?,
      consent3: json['consent3'] as bool?,
    );

Map<String, dynamic> _$RegisterRequestDtoToJson(_RegisterRequestDto instance) =>
    <String, dynamic>{
      'phone': instance.phone,
      'lastName': instance.lastName,
      'firstName': instance.firstName,
      'middleName': instance.middleName,
      'birthDate': instance.birthDate,
      'email': instance.email,
      'consent1': instance.consent1,
      'consent2': instance.consent2,
      'consent3': instance.consent3,
    };

_VerifyCodeRequestDto _$VerifyCodeRequestDtoFromJson(
  Map<String, dynamic> json,
) => _VerifyCodeRequestDto(
  phone: json['phone'] as String,
  code: json['code'] as String,
);

Map<String, dynamic> _$VerifyCodeRequestDtoToJson(
  _VerifyCodeRequestDto instance,
) => <String, dynamic>{'phone': instance.phone, 'code': instance.code};

_ResendCodeRequestDto _$ResendCodeRequestDtoFromJson(
  Map<String, dynamic> json,
) => _ResendCodeRequestDto(
  type: json['type'] as String,
  phone: json['phone'] as String,
);

Map<String, dynamic> _$ResendCodeRequestDtoToJson(
  _ResendCodeRequestDto instance,
) => <String, dynamic>{'type': instance.type, 'phone': instance.phone};
