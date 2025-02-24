import 'package:freezed_annotation/freezed_annotation.dart';
part 'sign_in_model.freezed.dart';
part 'sign_in_model.g.dart';

@Freezed(fromJson: false, toJson: true)
class SignInModel with _$SignInModel {
  const factory SignInModel({
    required String email,
    required String password,
  }) = _SignInModel;
}
