import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/features/garage/domain/entities/garage_car_update_input.dart';

part 'garage_car_update_request_dto.freezed.dart';
part 'garage_car_update_request_dto.g.dart';

@freezed
sealed class GarageCarUpdateRequestDto with _$GarageCarUpdateRequestDto {
  const factory GarageCarUpdateRequestDto({
    required String brand,
    required String model,
    required int year,
    required String vin,
    @JsonKey(name: 'car_mile') int? mileage,
    @JsonKey(name: 'privod') String? drive,
    @JsonKey(name: 'engine_type') String? engineType,
    @JsonKey(name: 'engine_vol') double? engineVolume,
    @JsonKey(name: 'engine_power') int? enginePower,
    @JsonKey(name: 'engine_name') String? engineName,
    @JsonKey(name: 'type_kuzov') int? bodyType,
    @JsonKey(name: 'reg_number') String? registrationNumber,
    @JsonKey(name: 'kpp') String? transmission,
    String? color,
    String? description,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default([])
    List<String> media,
  }) = _GarageCarUpdateRequestDto;

  factory GarageCarUpdateRequestDto.fromJson(Map<String, dynamic> json) =>
      _$GarageCarUpdateRequestDtoFromJson(json);
}

extension GarageCarUpdateMapper on GarageCarUpdateInput {
  GarageCarUpdateRequestDto toDto() => GarageCarUpdateRequestDto(
    brand: brand,
    model: model,
    year: year,
    vin: vin,
    mileage: mileage,
    drive: drive,
    engineType: engineType,
    engineVolume: engineVolume,
    enginePower: enginePower,
    engineName: engineName,
    bodyType: bodyType,
    registrationNumber: registrationNumber,
    transmission: transmission,
    color: color,
    description: description,
    media: media,
  );
}
