import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_request_dto.freezed.dart';
part 'auth_request_dto.g.dart';

@freezed
sealed class LoginRequestDto with _$LoginRequestDto {
  const factory LoginRequestDto({required String phone}) = _LoginRequestDto;

  factory LoginRequestDto.fromJson(Map<String, dynamic> json) =>
      _$LoginRequestDtoFromJson(json);
}

@freezed
sealed class RegisterRequestDto with _$RegisterRequestDto {
  const factory RegisterRequestDto({
    required String phone,
    required String lastName,
    required String firstName,
    String? middleName,
    String? birthDate,
    String? email,
    bool? consent1,
    bool? consent2,
    bool? consent3,
  }) = _RegisterRequestDto;

  factory RegisterRequestDto.fromJson(Map<String, dynamic> json) =>
      _$RegisterRequestDtoFromJson(json);
}

@freezed
sealed class VerifyCodeRequestDto with _$VerifyCodeRequestDto {
  const factory VerifyCodeRequestDto({
    required String phone,
    required String code,
  }) = _VerifyCodeRequestDto;

  factory VerifyCodeRequestDto.fromJson(Map<String, dynamic> json) =>
      _$VerifyCodeRequestDtoFromJson(json);
}

@freezed
sealed class ResendCodeRequestDto with _$ResendCodeRequestDto {
  const factory ResendCodeRequestDto({
    required String type,
    required String phone,
  }) = _ResendCodeRequestDto;

  factory ResendCodeRequestDto.fromJson(Map<String, dynamic> json) =>
      _$ResendCodeRequestDtoFromJson(json);
}
