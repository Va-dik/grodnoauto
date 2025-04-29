import 'package:freezed_annotation/freezed_annotation.dart';

part 'service_center_model.freezed.dart';
part 'service_center_model.g.dart';

@freezed
class ServiceCenterModel with _$ServiceCenterModel {
  const factory ServiceCenterModel({
    required String name,
    required String address,
    required String phone,
  }) = _ServiceCenterModel;

  factory ServiceCenterModel.fromJson(Map<String, dynamic> json) =>
      _$ServiceCenterModelFromJson(json);
}
