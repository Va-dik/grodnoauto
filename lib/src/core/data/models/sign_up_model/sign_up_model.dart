import 'package:freezed_annotation/freezed_annotation.dart';
part 'sign_up_model.freezed.dart';
part 'sign_up_model.g.dart';

@freezed
class SignUpModel with _$SignUpModel {
  const factory SignUpModel({
    @JsonKey(name: 'first_name') required String name,
    @JsonKey(name: 'name') required String lastName,
    @JsonKey(name: 'otchestvo') required String patronymic,
    @JsonKey(name: 'birth_date') required String birthDate,
    @JsonKey(name: 'gender') required String gender,
    @JsonKey(name: 'country') required String country,
    @JsonKey(name: 'phone') required String phone,
    @JsonKey(name: 'email') required String email,
    @JsonKey(name: 'password') required String password,
  }) = _SignUpModel;

  factory SignUpModel.fromJson(Map<String, dynamic> json) =>
      _$SignUpModelFromJson(json);
}
