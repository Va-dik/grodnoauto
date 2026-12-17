// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'garage_car_update_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GarageCarUpdateRequestDto _$GarageCarUpdateRequestDtoFromJson(
  Map<String, dynamic> json,
) => _GarageCarUpdateRequestDto(
  brand: json['brand'] as String,
  model: json['model'] as String,
  year: (json['year'] as num).toInt(),
  vin: json['vin'] as String,
  mileage: (json['car_mile'] as num?)?.toInt(),
  drive: json['privod'] as String?,
  engineType: json['engine_type'] as String?,
  engineVolume: (json['engine_vol'] as num?)?.toDouble(),
  enginePower: (json['engine_power'] as num?)?.toInt(),
  engineName: json['engine_name'] as String?,
  bodyType: (json['type_kuzov'] as num?)?.toInt(),
  registrationNumber: json['reg_number'] as String?,
  transmission: json['kpp'] as String?,
  color: json['color'] as String?,
  description: json['description'] as String?,
);

Map<String, dynamic> _$GarageCarUpdateRequestDtoToJson(
  _GarageCarUpdateRequestDto instance,
) => <String, dynamic>{
  'brand': instance.brand,
  'model': instance.model,
  'year': instance.year,
  'vin': instance.vin,
  'car_mile': instance.mileage,
  'privod': instance.drive,
  'engine_type': instance.engineType,
  'engine_vol': instance.engineVolume,
  'engine_power': instance.enginePower,
  'engine_name': instance.engineName,
  'type_kuzov': instance.bodyType,
  'reg_number': instance.registrationNumber,
  'kpp': instance.transmission,
  'color': instance.color,
  'description': instance.description,
};
