import 'package:freezed_annotation/freezed_annotation.dart';

part 'car_model.freezed.dart';
part 'car_model.g.dart';

@freezed
sealed class CarModel with _$CarModel {
  const factory CarModel({
    required String brand,
    required String model,
    required String imageAsset,
    required String engineDetails,
    required String year,
  }) = _CarModel;

  factory CarModel.fromJson(Map<String, dynamic> json) =>
      _$CarModelFromJson(json);
}
