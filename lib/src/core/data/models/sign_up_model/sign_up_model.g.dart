// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_up_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SignUpModelImpl _$$SignUpModelImplFromJson(Map<String, dynamic> json) =>
    _$SignUpModelImpl(
      name: json['first_name'] as String,
      lastName: json['name'] as String,
      patronymic: json['otchestvo'] as String,
      birthDate: json['birth_date'] as String,
      gender: json['gender'] as String,
      country: json['country'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
    );

Map<String, dynamic> _$$SignUpModelImplToJson(_$SignUpModelImpl instance) =>
    <String, dynamic>{
      'first_name': instance.name,
      'name': instance.lastName,
      'otchestvo': instance.patronymic,
      'birth_date': instance.birthDate,
      'gender': instance.gender,
      'country': instance.country,
      'phone': instance.phone,
      'email': instance.email,
      'password': instance.password,
    };
