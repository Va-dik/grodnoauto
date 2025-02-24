// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SignInResponseModelImpl _$$SignInResponseModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SignInResponseModelImpl(
      status: json['status'] as String,
      jwtToken: json['authorisation'] == null
          ? null
          : JwtTokenModel.fromJson(
              json['authorisation'] as Map<String, dynamic>),
    );
