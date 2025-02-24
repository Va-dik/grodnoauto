import 'package:freezed_annotation/freezed_annotation.dart';
part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    @JsonKey(name: 'id') required int id,
    @JsonKey(name: 'first_name') required String name,
    @JsonKey(name: 'name') required String lastName,
    @JsonKey(name: 'otchestvo') required String patronymic,
    @JsonKey(name: 'birthdate') required String birthDate,
    @JsonKey(name: 'gender') required String gender,
    @JsonKey(name: 'country') required String country,
    @JsonKey(name: 'phone') required String phone,
    @JsonKey(name: 'email') required String email,
    @JsonKey(name: 'discountUser') required int discountUser,
    @JsonKey(name: 'discountMoney') required int discountMoney,
    @JsonKey(name: 'discountNumber') int? discountNumber,
    @JsonKey(name: 'email_verified_at') String? emailVerifiedAt,
    @JsonKey(name: 'created_at') required String createdAt,
    @JsonKey(name: 'updated_at') required String updatedAt,
    @JsonKey(name: 'role') required String role,
    @JsonKey(name: 'email_verification_code') String? emailVerificationCode,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}
