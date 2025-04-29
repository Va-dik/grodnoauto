// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'car_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CarModelImpl _$$CarModelImplFromJson(Map<String, dynamic> json) =>
    _$CarModelImpl(
      brand: json['brand'] as String,
      model: json['model'] as String,
      imageAsset: json['imageAsset'] as String,
      engineDetails: json['engineDetails'] as String,
      year: json['year'] as String,
    );

Map<String, dynamic> _$$CarModelImplToJson(_$CarModelImpl instance) =>
    <String, dynamic>{
      'brand': instance.brand,
      'model': instance.model,
      'imageAsset': instance.imageAsset,
      'engineDetails': instance.engineDetails,
      'year': instance.year,
    };
