import 'package:freezed_annotation/freezed_annotation.dart';
part 'brand_model.freezed.dart';
part 'brand_model.g.dart';

@freezed
sealed class BrandModel with _$BrandModel {
  const factory BrandModel({
    required String name,
    required String imageUrl,
    required int modelsAmount,
    
  }) = _BrandModel;

  factory BrandModel.fromJson(Map<String, dynamic> json) =>
      _$BrandModelFromJson(json);
}
