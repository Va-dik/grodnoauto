import 'package:freezed_annotation/freezed_annotation.dart';
part 'news_model.freezed.dart';
part 'news_model.g.dart';

@freezed
sealed class PromotionModel with _$PromotionModel {
  const factory PromotionModel({
    required String title,
    required String description,
    required String date,
    String? imageUrl,
  }) = _PromotionModel;

  factory PromotionModel.fromJson(Map<String, dynamic> json) =>
      _$PromotionModelFromJson(json);
}
