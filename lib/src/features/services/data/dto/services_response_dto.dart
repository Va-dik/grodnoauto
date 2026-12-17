import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/core/data/models/service_center/service_center_model.dart';

part 'services_response_dto.freezed.dart';
part 'services_response_dto.g.dart';

@freezed
sealed class ServicesResponseDto with _$ServicesResponseDto {
  const factory ServicesResponseDto({
    required bool success,
    ServicesDataDto? data,
    String? message,
  }) = _ServicesResponseDto;

  factory ServicesResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ServicesResponseDtoFromJson(json);
}

@freezed
sealed class ServicesDataDto with _$ServicesDataDto {
  const factory ServicesDataDto({@Default([]) List<ServiceCenterDto> shops}) =
      _ServicesDataDto;

  factory ServicesDataDto.fromJson(Map<String, dynamic> json) =>
      _$ServicesDataDtoFromJson(json);
}

@freezed
sealed class ServiceCenterDto with _$ServiceCenterDto {
  const factory ServiceCenterDto({
    required int id,
    required String name,
    String? city,
    String? description,
    String? address,
    String? phone,
    @JsonKey(name: 'oclock') String? openingHours,
    String? email,
    String? image,
  }) = _ServiceCenterDto;

  factory ServiceCenterDto.fromJson(Map<String, dynamic> json) =>
      _$ServiceCenterDtoFromJson(json);
}

extension ServiceCenterDtoMapper on ServiceCenterDto {
  ServiceCenterModel toEntity() => ServiceCenterModel(
    id: id,
    name: name,
    city: city,
    description: description,
    address: address,
    phone: phone,
    openingHours: openingHours,
    email: email,
    image: image,
  );
}
