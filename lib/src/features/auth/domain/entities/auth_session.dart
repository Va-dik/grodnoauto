import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_session.freezed.dart';

@freezed
sealed class AuthSession with _$AuthSession {
  const factory AuthSession({
    required String token,
    required UserEntity user,
  }) = _AuthSession;
}

@freezed
sealed class UserEntity with _$UserEntity {
  const factory UserEntity({
    required int id,
    required String lastName,
    required String firstName,
    String? middleName,
    required String phone,
    String? email,
    String? birthDate,
    String? gender,
    String? country,
    String? role,
    String? image,
    String? bonusBalance,
    required bool consent1,
    required bool consent2,
    required bool consent3,
  }) = _UserEntity;
}