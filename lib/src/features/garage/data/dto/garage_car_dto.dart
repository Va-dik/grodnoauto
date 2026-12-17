import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/features/garage/domain/entities/garage_car.dart';

part 'garage_car_dto.freezed.dart';
part 'garage_car_dto.g.dart';

int? _asInt(Object? value) => switch (value) {
  num number => number.toInt(),
  String text => int.tryParse(text),
  _ => null,
};

double? _asDouble(Object? value) => switch (value) {
  num number => number.toDouble(),
  String text => double.tryParse(text),
  _ => null,
};

List<String> _asStringList(Object? value) => switch (value) {
  List<dynamic> items => items.whereType<String>().toList(),
  _ => const [],
};

@freezed
sealed class GarageCarDto with _$GarageCarDto {
  const factory GarageCarDto({
    required int id,
    String? brand,
    String? model,
    @JsonKey(fromJson: _asInt) int? year,
    @JsonKey(name: 'car_mile', fromJson: _asInt) int? mileage,
    @JsonKey(name: 'privod') String? drive,
    @JsonKey(name: 'engine_type') String? engineType,
    @JsonKey(name: 'engine_vol', fromJson: _asDouble) double? engineVolume,
    @JsonKey(name: 'engine_power', fromJson: _asInt) int? enginePower,
    @JsonKey(name: 'engine_name') String? engineName,
    @JsonKey(name: 'type_kuzov', fromJson: _asInt) int? bodyType,
    @JsonKey(name: 'reg_number') String? registrationNumber,
    String? vin,
    String? kpp,
    String? color,
    String? description,
    @JsonKey(fromJson: _asStringList) @Default([]) List<String> media,
    @JsonKey(name: 'date_view') String? lastInspectionDate,
    @JsonKey(name: 'date_update_oil') String? oilChangeDate,
    @JsonKey(name: 'technical_inspection_date') String? technicalInspectionDate,
    Map<String, dynamic>? data,
  }) = _GarageCarDto;

  factory GarageCarDto.fromJson(Map<String, dynamic> json) =>
      _$GarageCarDtoFromJson(json);
}

@freezed
sealed class GarageListResponseDto with _$GarageListResponseDto {
  const factory GarageListResponseDto({
    required bool success,
    GarageListDataDto? data,
    String? message,
  }) = _GarageListResponseDto;

  factory GarageListResponseDto.fromJson(Map<String, dynamic> json) =>
      _$GarageListResponseDtoFromJson(json);
}

@freezed
sealed class GarageListDataDto with _$GarageListDataDto {
  const factory GarageListDataDto({@Default([]) List<GarageCarDto> autos}) =
      _GarageListDataDto;

  factory GarageListDataDto.fromJson(Map<String, dynamic> json) =>
      _$GarageListDataDtoFromJson(json);
}

@freezed
sealed class GarageCarResponseDto with _$GarageCarResponseDto {
  const factory GarageCarResponseDto({
    required bool success,
    GarageCarDataDto? data,
    String? message,
  }) = _GarageCarResponseDto;

  factory GarageCarResponseDto.fromJson(Map<String, dynamic> json) =>
      _$GarageCarResponseDtoFromJson(json);
}

@freezed
sealed class GarageCarDataDto with _$GarageCarDataDto {
  const factory GarageCarDataDto({GarageCarDto? auto}) = _GarageCarDataDto;

  factory GarageCarDataDto.fromJson(Map<String, dynamic> json) =>
      _$GarageCarDataDtoFromJson(json);
}

@freezed
sealed class GarageActionResponseDto with _$GarageActionResponseDto {
  const factory GarageActionResponseDto({
    required bool success,
    String? message,
    String? error,
  }) = _GarageActionResponseDto;

  factory GarageActionResponseDto.fromJson(Map<String, dynamic> json) =>
      _$GarageActionResponseDtoFromJson(json);
}

extension GarageCarDtoMapper on GarageCarDto {
  GarageCar toEntity() => GarageCar(
    id: id,
    brand: brand,
    model: model,
    year: year,
    mileage: mileage,
    drive: drive,
    engineType: engineType,
    engineVolume: engineVolume,
    enginePower: enginePower,
    engineName: engineName,
    bodyType: bodyType,
    registrationNumber: registrationNumber,
    vin: vin,
    transmission: kpp,
    color: color,
    description: description,
    media: media,
    lastInspectionDate: lastInspectionDate,
    oilChangeDate: oilChangeDate,
    technicalInspectionDate: technicalInspectionDate,
    extraData: data,
  );
}
