import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/features/auth/data/dto/user_dto.dart';

part 'auth_response_dto.freezed.dart';
part 'auth_response_dto.g.dart';

@freezed
sealed class AuthResponseDto with _$AuthResponseDto {
  const factory AuthResponseDto({
    @JsonKey(fromJson: _boolFromJson) bool? success,
    @JsonKey(fromJson: _stringFromJson) String? message,
    String? status,
    String? token,
    @JsonKey(name: 'expires_in', fromJson: _expiresInFromJson)
    int? expiresIn,
    // Сырое значение: бэк может прислать TTL в секундах, unix-время или
    // ISO-дату — интерпретирует репозиторий, парсинг здесь не падает.
    Object? expires,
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
    @JsonKey(name: 'expires_in', fromJson: _expiresInFromJson)
    int? expiresIn,
    Object? expires,
  }) = _AuthorisationDto;

  factory AuthorisationDto.fromJson(Map<String, dynamic> json) =>
      _$AuthorisationDtoFromJson(json);
}

/// expires_in может прийти числом или строкой; мусор превращаем в null,
/// чтобы не ронять весь verify из-за необязательного поля.
int? _expiresInFromJson(Object? value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value.trim());
  return null;
}

bool? _boolFromJson(Object? value) {
  if (value is bool) return value;
  if (value is num) return value != 0;
  if (value is String) {
    final normalized = value.trim().toLowerCase();
    if (normalized == 'true' || normalized == '1') return true;
    if (normalized == 'false' || normalized == '0') return false;
  }
  return null;
}

String? _stringFromJson(Object? value) {
  if (value is String) return value;
  if (value is num || value is bool) return value.toString();
  return null;
}
