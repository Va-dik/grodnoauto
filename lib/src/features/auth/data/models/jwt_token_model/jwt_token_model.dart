import 'package:freezed_annotation/freezed_annotation.dart';
part 'jwt_token_model.freezed.dart';

@Freezed(fromJson: false, toJson: false)
class JwtTokenModel with _$JwtTokenModel {
  const JwtTokenModel._();

  const factory JwtTokenModel({
    required String accessToken,
    @Default(21600) int expiresIn,
  }) = _JwtTokenModel;

  factory JwtTokenModel.fromJson(Map<String, dynamic> json) => JwtTokenModel(
        accessToken: (json['token'] ?? json['access_token'] as String),
      );

  bool get hasExpired => DateTime.now().millisecondsSinceEpoch > expiresIn;
}
