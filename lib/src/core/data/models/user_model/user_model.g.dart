// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      id: (json['id'] as num).toInt(),
      name: json['first_name'] as String,
      lastName: json['name'] as String,
      patronymic: json['otchestvo'] as String,
      birthDate: json['birthdate'] as String,
      gender: json['gender'] as String,
      country: json['country'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String,
      discountUser: (json['discountUser'] as num).toInt(),
      discountMoney: (json['discountMoney'] as num).toInt(),
      discountNumber: (json['discountNumber'] as num?)?.toInt(),
      emailVerifiedAt: json['email_verified_at'] as String?,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      role: json['role'] as String,
      emailVerificationCode: json['email_verification_code'] as String?,
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'first_name': instance.name,
      'name': instance.lastName,
      'otchestvo': instance.patronymic,
      'birthdate': instance.birthDate,
      'gender': instance.gender,
      'country': instance.country,
      'phone': instance.phone,
      'email': instance.email,
      'discountUser': instance.discountUser,
      'discountMoney': instance.discountMoney,
      'discountNumber': instance.discountNumber,
      'email_verified_at': instance.emailVerifiedAt,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'role': instance.role,
      'email_verification_code': instance.emailVerificationCode,
    };
