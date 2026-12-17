import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/features/profile/domain/entities/profile_consent.dart';

part 'update_consent_request_dto.freezed.dart';
part 'update_consent_request_dto.g.dart';

@freezed
sealed class UpdateConsentRequestDto with _$UpdateConsentRequestDto {
  const factory UpdateConsentRequestDto({
    required String name,
    required bool value,
  }) = _UpdateConsentRequestDto;

  factory UpdateConsentRequestDto.fromJson(Map<String, dynamic> json) =>
      _$UpdateConsentRequestDtoFromJson(json);
}

extension ProfileConsentRequestMapper on ProfileConsent {
  UpdateConsentRequestDto toDto(bool value) =>
      UpdateConsentRequestDto(name: apiName, value: value);
}
