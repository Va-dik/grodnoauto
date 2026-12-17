import 'package:freezed_annotation/freezed_annotation.dart';

part 'phone_change_request_dto.freezed.dart';
part 'phone_change_request_dto.g.dart';

@freezed
sealed class PhoneChangeRequestDto with _$PhoneChangeRequestDto {
  const factory PhoneChangeRequestDto({
    required String type,
    @JsonKey(includeIfNull: false) String? phone,
    @JsonKey(includeIfNull: false) String? code,
  }) = _PhoneChangeRequestDto;

  factory PhoneChangeRequestDto.fromJson(Map<String, dynamic> json) =>
      _$PhoneChangeRequestDtoFromJson(json);
}
