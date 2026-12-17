import 'package:freezed_annotation/freezed_annotation.dart';

part 'garage_car.freezed.dart';

@freezed
sealed class GarageCar with _$GarageCar {
  const factory GarageCar({
    required int id,
    String? brand,
    String? model,
    int? year,
    int? mileage,
    String? drive,
    String? engineType,
    double? engineVolume,
    int? enginePower,
    String? engineName,
    int? bodyType,
    String? registrationNumber,
    String? vin,
    String? transmission,
    String? color,
    String? description,
    @Default([]) List<String> media,
    String? lastInspectionDate,
    String? oilChangeDate,
    String? technicalInspectionDate,
    Map<String, dynamic>? extraData,
  }) = _GarageCar;

  const GarageCar._();

  String get displayName => [
    brand,
    model,
    if (year != null) year.toString(),
  ].where((part) => part?.trim().isNotEmpty == true).join(' ');

  String get engineDetails => [
    if (engineVolume != null) '$engineVolume л',
    if (engineType != null) _displayValue(engineType!),
    if (enginePower != null) '$enginePower л.с.',
    engineName,
    if (drive != null) _displayValue(drive!),
  ].where((part) => part?.trim().isNotEmpty == true).join(', ');

  static String _displayValue(String value) => switch (value.toUpperCase()) {
    'PETROL' => 'бензин',
    'DIESEL' => 'дизель',
    'GAS' => 'газ',
    'HYBRID' => 'гибрид',
    'ELECTRIC' => 'электро',
    'FWD' => 'передний привод',
    'RWD' => 'задний привод',
    'AWD' || '4WD' => 'полный привод',
    '2WD' => '2WD',
    _ => value,
  };
}
