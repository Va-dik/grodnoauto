import 'package:freezed_annotation/freezed_annotation.dart';

part 'garage_car_update_input.freezed.dart';

@freezed
sealed class GarageCarUpdateInput with _$GarageCarUpdateInput {
  const factory GarageCarUpdateInput({
    required int id,
    required String brand,
    required String model,
    required int year,
    required String vin,
    int? mileage,
    String? drive,
    String? engineType,
    double? engineVolume,
    int? enginePower,
    String? engineName,
    int? bodyType,
    String? registrationNumber,
    String? transmission,
    String? color,
    String? description,
    @Default([]) List<String> media,
  }) = _GarageCarUpdateInput;
}
