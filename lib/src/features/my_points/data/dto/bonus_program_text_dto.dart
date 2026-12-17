import 'package:freezed_annotation/freezed_annotation.dart';

part 'bonus_program_text_dto.freezed.dart';
part 'bonus_program_text_dto.g.dart';

@freezed
sealed class BonusProgramTextResponseDto with _$BonusProgramTextResponseDto {
  const factory BonusProgramTextResponseDto({
    required bool success,
    BonusProgramTextDataDto? data,
    String? message,
  }) = _BonusProgramTextResponseDto;

  factory BonusProgramTextResponseDto.fromJson(Map<String, dynamic> json) =>
      _$BonusProgramTextResponseDtoFromJson(json);
}

@freezed
sealed class BonusProgramTextDataDto with _$BonusProgramTextDataDto {
  const factory BonusProgramTextDataDto({required String text}) =
      _BonusProgramTextDataDto;

  factory BonusProgramTextDataDto.fromJson(Map<String, dynamic> json) =>
      _$BonusProgramTextDataDtoFromJson(json);
}
