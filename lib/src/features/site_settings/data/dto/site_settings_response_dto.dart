import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/features/site_settings/domain/entities/site_settings.dart';

part 'site_settings_response_dto.freezed.dart';
part 'site_settings_response_dto.g.dart';

@freezed
sealed class SiteSettingsResponseDto with _$SiteSettingsResponseDto {
  const factory SiteSettingsResponseDto({
    required bool success,
    SiteSettingsDataDto? data,
    String? message,
  }) = _SiteSettingsResponseDto;

  factory SiteSettingsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$SiteSettingsResponseDtoFromJson(json);
}

@freezed
sealed class SiteSettingsDataDto with _$SiteSettingsDataDto {
  const factory SiteSettingsDataDto({SiteSettingsDto? settings}) =
      _SiteSettingsDataDto;

  factory SiteSettingsDataDto.fromJson(Map<String, dynamic> json) =>
      _$SiteSettingsDataDtoFromJson(json);
}

@freezed
sealed class SiteSettingsDto with _$SiteSettingsDto {
  const factory SiteSettingsDto({
    String? phone,
    @JsonKey(name: 'short_number') String? shortNumber,
    @JsonKey(name: 'consultation_phone') String? consultationPhone,
    @JsonKey(name: 'feedback_phone_1') String? feedbackPhone1,
    @JsonKey(name: 'feedback_phone_2') String? feedbackPhone2,
    @JsonKey(name: 'email_service') String? emailService,
    @JsonKey(name: 'email_marketing') String? emailMarketing,
    String? address,
    @JsonKey(name: 'work_time') String? workTime,
    @JsonKey(name: 'copyright_text') String? copyrightText,
    @JsonKey(name: 'legal_info') String? legalInfo,
  }) = _SiteSettingsDto;

  factory SiteSettingsDto.fromJson(Map<String, dynamic> json) =>
      _$SiteSettingsDtoFromJson(json);
}

extension SiteSettingsDtoMapper on SiteSettingsDto {
  SiteSettings toEntity() {
    const defaults = SiteSettings();
    return SiteSettings(
      phone: _valueOrDefault(phone, defaults.phone),
      shortNumber: _valueOrDefault(shortNumber, defaults.shortNumber),
      consultationPhone: _valueOrDefault(
        consultationPhone,
        defaults.consultationPhone,
      ),
      feedbackPhone1: _valueOrDefault(feedbackPhone1, defaults.feedbackPhone1),
      feedbackPhone2: _valueOrDefault(feedbackPhone2, defaults.feedbackPhone2),
      emailService: _valueOrDefault(emailService, defaults.emailService),
      emailMarketing: _valueOrDefault(emailMarketing, defaults.emailMarketing),
      address: _valueOrDefault(address, defaults.address),
      workTime: _valueOrDefault(workTime, defaults.workTime),
      copyrightText: _valueOrDefault(copyrightText, defaults.copyrightText),
      legalInfo: _valueOrDefault(legalInfo, defaults.legalInfo),
    );
  }
}

String _valueOrDefault(String? value, String fallback) =>
    value?.trim().isNotEmpty == true ? value!.trim() : fallback;
