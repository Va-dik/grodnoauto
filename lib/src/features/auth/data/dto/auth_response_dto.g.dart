// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuthResponseDto _$AuthResponseDtoFromJson(Map<String, dynamic> json) =>
    _AuthResponseDto(
      status: json['status'] as String?,
      token: json['token'] as String?,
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
      'status': instance.status,
      'token': instance.token,
      'user': instance.user,
      'authorisation': instance.authorisation,
    };

_AuthorisationDto _$AuthorisationDtoFromJson(Map<String, dynamic> json) =>
    _AuthorisationDto(
      token: json['token'] as String?,
      type: json['type'] as String?,
    );

Map<String, dynamic> _$AuthorisationDtoToJson(_AuthorisationDto instance) =>
    <String, dynamic>{'token': instance.token, 'type': instance.type};
