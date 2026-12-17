// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bonus_program_text_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BonusProgramTextResponseDto _$BonusProgramTextResponseDtoFromJson(
  Map<String, dynamic> json,
) => _BonusProgramTextResponseDto(
  success: json['success'] as bool,
  data: json['data'] == null
      ? null
      : BonusProgramTextDataDto.fromJson(json['data'] as Map<String, dynamic>),
  message: json['message'] as String?,
);

Map<String, dynamic> _$BonusProgramTextResponseDtoToJson(
  _BonusProgramTextResponseDto instance,
) => <String, dynamic>{
  'success': instance.success,
  'data': instance.data,
  'message': instance.message,
};

_BonusProgramTextDataDto _$BonusProgramTextDataDtoFromJson(
  Map<String, dynamic> json,
) => _BonusProgramTextDataDto(text: json['text'] as String);

Map<String, dynamic> _$BonusProgramTextDataDtoToJson(
  _BonusProgramTextDataDto instance,
) => <String, dynamic>{'text': instance.text};
