import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/features/auth/domain/entities/auth_session.dart';

part 'user_dto.freezed.dart';
part 'user_dto.g.dart';

bool _boolFromApi(Object? value) {
  if (value is bool) return value;
  if (value is num) return value != 0;
  if (value is String) return value == '1' || value.toLowerCase() == 'true';
  return false;
}

Object _boolToApi(bool value) => value ? 1 : 0;

String? _stringFromApi(Object? value) => value?.toString();

@freezed
sealed class UserDto with _$UserDto {
  const factory UserDto({
    required int id,
    @JsonKey(name: 'name') required String lastName,
    @JsonKey(name: 'first_name') required String firstName,
    @JsonKey(name: 'otchestvo') String? middleName,
    @JsonKey(name: 'middle_name') String? apiMiddleName,
    required String phone,
    String? email,
    @JsonKey(name: 'birthdate') String? birthDate,
    String? gender,
    String? country,
    String? role,
    String? image,
    @JsonKey(name: 'bonus_balance', fromJson: _stringFromApi)
    String? bonusBalance,
    @JsonKey(fromJson: _boolFromApi, toJson: _boolToApi)
    @Default(false)
    bool consent1,
    @JsonKey(fromJson: _boolFromApi, toJson: _boolToApi)
    @Default(false)
    bool consent2,
    @JsonKey(fromJson: _boolFromApi, toJson: _boolToApi)
    @Default(false)
    bool consent3,
  }) = _UserDto;

  factory UserDto.fromJson(Map<String, dynamic> json) =>
      _$UserDtoFromJson(json);
}

extension UserDtoMapper on UserDto {
  UserEntity toEntity() => UserEntity(
        id: id,
        lastName: lastName,
        firstName: firstName,
        middleName: middleName ?? apiMiddleName,
        phone: phone,
        email: email,
        birthDate: birthDate,
        gender: gender,
        country: country,
        role: role,
        image: image,
        bonusBalance: bonusBalance,
        consent1: consent1,
        consent2: consent2,
        consent3: consent3,
      );
}