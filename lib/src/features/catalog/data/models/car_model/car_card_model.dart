import 'package:freezed_annotation/freezed_annotation.dart';
part 'car_card_model.freezed.dart';

@freezed
abstract class CarCardModel with _$CarCardModel {
  const factory CarCardModel({
    required String imageUrl,
    required String title,
    required String subtitle,
    required String specs,
    required double price,
    required double monthlyPayment,
    @Default(true) bool isAvailable,
    @Default(false) bool isPriceReduced,
  }) = _CarCardModel;
}
