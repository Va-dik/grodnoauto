// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'garage_car_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GarageCarDto _$GarageCarDtoFromJson(Map<String, dynamic> json) =>
    _GarageCarDto(
      id: (json['id'] as num).toInt(),
      brand: json['brand'] as String?,
      model: json['model'] as String?,
      year: _asInt(json['year']),
      mileage: _asInt(json['car_mile']),
      drive: json['privod'] as String?,
      engineType: json['engine_type'] as String?,
      engineVolume: _asDouble(json['engine_vol']),
      enginePower: _asInt(json['engine_power']),
      engineName: json['engine_name'] as String?,
      bodyType: _asInt(json['type_kuzov']),
      registrationNumber: json['reg_number'] as String?,
      vin: json['vin'] as String?,
      kpp: json['kpp'] as String?,
      color: json['color'] as String?,
      description: json['description'] as String?,
      media: json['media'] == null ? const [] : _asStringList(json['media']),
      lastInspectionDate: json['date_view'] as String?,
      oilChangeDate: json['date_update_oil'] as String?,
      technicalInspectionDate: json['technical_inspection_date'] as String?,
      data: json['data'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$GarageCarDtoToJson(_GarageCarDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'brand': instance.brand,
      'model': instance.model,
      'year': instance.year,
      'car_mile': instance.mileage,
      'privod': instance.drive,
      'engine_type': instance.engineType,
      'engine_vol': instance.engineVolume,
      'engine_power': instance.enginePower,
      'engine_name': instance.engineName,
      'type_kuzov': instance.bodyType,
      'reg_number': instance.registrationNumber,
      'vin': instance.vin,
      'kpp': instance.kpp,
      'color': instance.color,
      'description': instance.description,
      'media': instance.media,
      'date_view': instance.lastInspectionDate,
      'date_update_oil': instance.oilChangeDate,
      'technical_inspection_date': instance.technicalInspectionDate,
      'data': instance.data,
    };

_GarageListResponseDto _$GarageListResponseDtoFromJson(
  Map<String, dynamic> json,
) => _GarageListResponseDto(
  success: json['success'] as bool,
  data: json['data'] == null
      ? null
      : GarageListDataDto.fromJson(json['data'] as Map<String, dynamic>),
  message: json['message'] as String?,
);

Map<String, dynamic> _$GarageListResponseDtoToJson(
  _GarageListResponseDto instance,
) => <String, dynamic>{
  'success': instance.success,
  'data': instance.data,
  'message': instance.message,
};

_GarageListDataDto _$GarageListDataDtoFromJson(Map<String, dynamic> json) =>
    _GarageListDataDto(
      autos:
          (json['autos'] as List<dynamic>?)
              ?.map((e) => GarageCarDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$GarageListDataDtoToJson(_GarageListDataDto instance) =>
    <String, dynamic>{'autos': instance.autos};

_GarageCarResponseDto _$GarageCarResponseDtoFromJson(
  Map<String, dynamic> json,
) => _GarageCarResponseDto(
  success: json['success'] as bool,
  data: json['data'] == null
      ? null
      : GarageCarDataDto.fromJson(json['data'] as Map<String, dynamic>),
  message: json['message'] as String?,
);

Map<String, dynamic> _$GarageCarResponseDtoToJson(
  _GarageCarResponseDto instance,
) => <String, dynamic>{
  'success': instance.success,
  'data': instance.data,
  'message': instance.message,
};

_GarageCarDataDto _$GarageCarDataDtoFromJson(Map<String, dynamic> json) =>
    _GarageCarDataDto(
      auto: json['auto'] == null
          ? null
          : GarageCarDto.fromJson(json['auto'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GarageCarDataDtoToJson(_GarageCarDataDto instance) =>
    <String, dynamic>{'auto': instance.auto};

_GarageActionResponseDto _$GarageActionResponseDtoFromJson(
  Map<String, dynamic> json,
) => _GarageActionResponseDto(
  success: json['success'] as bool,
  message: json['message'] as String?,
  error: json['error'] as String?,
);

Map<String, dynamic> _$GarageActionResponseDtoToJson(
  _GarageActionResponseDto instance,
) => <String, dynamic>{
  'success': instance.success,
  'message': instance.message,
  'error': instance.error,
};
