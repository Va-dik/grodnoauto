// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuthResponseDto _$AuthResponseDtoFromJson(Map<String, dynamic> json) =>
    _AuthResponseDto(
      success: _boolFromJson(json['success']),
      message: _stringFromJson(json['message']),
      status: json['status'] as String?,
      token: json['token'] as String?,
      expiresIn: _expiresInFromJson(json['expires_in']),
      expires: json['expires'],
      user: json['user'] == null
          ? null
          : UserDto.fromJson(json['user'] as Map<String, dynamic>),
      authorisation: json['authorisation'] == null
          ? null
          : AuthorisationDto.fromJson(
              json['authorisation'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$AuthResponseDtoToJson(_AuthResponseDto instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'status': instance.status,
      'token': instance.token,
      'expires_in': instance.expiresIn,
      'expires': instance.expires,
      'user': instance.user,
      'authorisation': instance.authorisation,
    };

_AuthorisationDto _$AuthorisationDtoFromJson(Map<String, dynamic> json) =>
    _AuthorisationDto(
      token: json['token'] as String?,
      type: json['type'] as String?,
      expiresIn: _expiresInFromJson(json['expires_in']),
      expires: json['expires'],
    );

Map<String, dynamic> _$AuthorisationDtoToJson(_AuthorisationDto instance) =>
    <String, dynamic>{
      'token': instance.token,
      'type': instance.type,
      'expires_in': instance.expiresIn,
      'expires': instance.expires,
    };
