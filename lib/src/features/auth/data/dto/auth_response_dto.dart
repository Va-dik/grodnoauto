import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/features/auth/data/dto/user_dto.dart';

part 'auth_response_dto.freezed.dart';
part 'auth_response_dto.g.dart';

@freezed
sealed class AuthResponseDto with _$AuthResponseDto {
  const factory AuthResponseDto({
    String? status,
    String? token,
    UserDto? user,
    AuthorisationDto? authorisation,
  }) = _AuthResponseDto;

  factory AuthResponseDto.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseDtoFromJson(json);
}

@freezed
sealed class AuthorisationDto with _$AuthorisationDto {
  const factory AuthorisationDto({
    String? token,
    String? type,
  }) = _AuthorisationDto;

  factory AuthorisationDto.fromJson(Map<String, dynamic> json) =>
      _$AuthorisationDtoFromJson(json);
}