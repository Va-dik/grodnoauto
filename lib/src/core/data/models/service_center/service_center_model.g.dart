// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_center_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ServiceCenterModel _$ServiceCenterModelFromJson(Map<String, dynamic> json) =>
    _ServiceCenterModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      city: json['city'] as String?,
      description: json['description'] as String?,
      address: json['address'] as String?,
      phone: json['phone'] as String?,
      openingHours: json['openingHours'] as String?,
      email: json['email'] as String?,
      image: json['image'] as String?,
    );

Map<String, dynamic> _$ServiceCenterModelToJson(_ServiceCenterModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'city': instance.city,
      'description': instance.description,
      'address': instance.address,
      'phone': instance.phone,
      'openingHours': instance.openingHours,
      'email': instance.email,
      'image': instance.image,
    };
