import 'package:freezed_annotation/freezed_annotation.dart';

part 'service_center_model.freezed.dart';
part 'service_center_model.g.dart';

@freezed
sealed class ServiceCenterModel with _$ServiceCenterModel {
  const factory ServiceCenterModel({
    required int id,
    required String name,
    String? city,
    String? description,
    String? address,
    String? phone,
    String? openingHours,
    String? email,
    String? image,
  }) = _ServiceCenterModel;

  factory ServiceCenterModel.fromJson(Map<String, dynamic> json) =>
      _$ServiceCenterModelFromJson(json);
}
