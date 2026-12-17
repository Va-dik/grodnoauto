// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'services_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ServicesResponseDto _$ServicesResponseDtoFromJson(Map<String, dynamic> json) =>
    _ServicesResponseDto(
      success: json['success'] as bool,
      data: json['data'] == null
          ? null
          : ServicesDataDto.fromJson(json['data'] as Map<String, dynamic>),
      message: json['message'] as String?,
    );

Map<String, dynamic> _$ServicesResponseDtoToJson(
  _ServicesResponseDto instance,
) => <String, dynamic>{
  'success': instance.success,
  'data': instance.data,
  'message': instance.message,
};

_ServicesDataDto _$ServicesDataDtoFromJson(Map<String, dynamic> json) =>
    _ServicesDataDto(
      shops:
          (json['shops'] as List<dynamic>?)
              ?.map((e) => ServiceCenterDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$ServicesDataDtoToJson(_ServicesDataDto instance) =>
    <String, dynamic>{'shops': instance.shops};

_ServiceCenterDto _$ServiceCenterDtoFromJson(Map<String, dynamic> json) =>
    _ServiceCenterDto(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      city: json['city'] as String?,
      description: json['description'] as String?,
      address: json['address'] as String?,
      phone: json['phone'] as String?,
      openingHours: json['oclock'] as String?,
      email: json['email'] as String?,
      image: json['image'] as String?,
    );

Map<String, dynamic> _$ServiceCenterDtoToJson(_ServiceCenterDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'city': instance.city,
      'description': instance.description,
      'address': instance.address,
      'phone': instance.phone,
      'oclock': instance.openingHours,
      'email': instance.email,
      'image': instance.image,
    };
