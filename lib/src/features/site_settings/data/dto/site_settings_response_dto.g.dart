// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'site_settings_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SiteSettingsResponseDto _$SiteSettingsResponseDtoFromJson(
  Map<String, dynamic> json,
) => _SiteSettingsResponseDto(
  success: json['success'] as bool,
  data: json['data'] == null
      ? null
      : SiteSettingsDataDto.fromJson(json['data'] as Map<String, dynamic>),
  message: json['message'] as String?,
);

Map<String, dynamic> _$SiteSettingsResponseDtoToJson(
  _SiteSettingsResponseDto instance,
) => <String, dynamic>{
  'success': instance.success,
  'data': instance.data,
  'message': instance.message,
};

_SiteSettingsDataDto _$SiteSettingsDataDtoFromJson(Map<String, dynamic> json) =>
    _SiteSettingsDataDto(
      settings: json['settings'] == null
          ? null
          : SiteSettingsDto.fromJson(json['settings'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SiteSettingsDataDtoToJson(
  _SiteSettingsDataDto instance,
) => <String, dynamic>{'settings': instance.settings};

_SiteSettingsDto _$SiteSettingsDtoFromJson(Map<String, dynamic> json) =>
    _SiteSettingsDto(
      phone: json['phone'] as String?,
      shortNumber: json['short_number'] as String?,
      consultationPhone: json['consultation_phone'] as String?,
      feedbackPhone1: json['feedback_phone_1'] as String?,
      feedbackPhone2: json['feedback_phone_2'] as String?,
      emailService: json['email_service'] as String?,
      emailMarketing: json['email_marketing'] as String?,
      address: json['address'] as String?,
      workTime: json['work_time'] as String?,
      copyrightText: json['copyright_text'] as String?,
      legalInfo: json['legal_info'] as String?,
    );

Map<String, dynamic> _$SiteSettingsDtoToJson(_SiteSettingsDto instance) =>
    <String, dynamic>{
      'phone': instance.phone,
      'short_number': instance.shortNumber,
      'consultation_phone': instance.consultationPhone,
      'feedback_phone_1': instance.feedbackPhone1,
      'feedback_phone_2': instance.feedbackPhone2,
      'email_service': instance.emailService,
      'email_marketing': instance.emailMarketing,
      'address': instance.address,
      'work_time': instance.workTime,
      'copyright_text': instance.copyrightText,
      'legal_info': instance.legalInfo,
    };
