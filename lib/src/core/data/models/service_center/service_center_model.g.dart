// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_center_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ServiceCenterModelImpl _$$ServiceCenterModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ServiceCenterModelImpl(
      name: json['name'] as String,
      address: json['address'] as String,
      phone: json['phone'] as String,
    );

Map<String, dynamic> _$$ServiceCenterModelImplToJson(
        _$ServiceCenterModelImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'address': instance.address,
      'phone': instance.phone,
    };
