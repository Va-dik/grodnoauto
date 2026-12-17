// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_order_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateOrderRequestDto _$CreateOrderRequestDtoFromJson(
  Map<String, dynamic> json,
) => _CreateOrderRequestDto(
  type: (json['type'] as num).toInt(),
  shopId: (json['shopId'] as num?)?.toInt(),
  carId: (json['carId'] as num?)?.toInt(),
  name: json['name'] as String?,
  phone: json['phone'] as String?,
  description: json['description'] as String?,
);

Map<String, dynamic> _$CreateOrderRequestDtoToJson(
  _CreateOrderRequestDto instance,
) => <String, dynamic>{
  'type': instance.type,
  'shopId': ?instance.shopId,
  'carId': ?instance.carId,
  'name': ?instance.name,
  'phone': ?instance.phone,
  'description': ?instance.description,
};
