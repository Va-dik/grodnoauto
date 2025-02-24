import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/features/auth/data/models/jwt_token_model/jwt_token_model.dart';
part 'auth_response_model.freezed.dart';
part 'auth_response_model.g.dart';

@Freezed(toJson: false)
class AuthResponseModel with _$AuthResponseModel {
  const factory AuthResponseModel({
    @JsonKey(name: 'status') required String status,
    @JsonKey(name: 'authorisation') JwtTokenModel? jwtToken,
  }) = _SignInResponseModel;

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseModelFromJson(json);
}
