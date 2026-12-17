import 'package:freezed_annotation/freezed_annotation.dart';
part 'jwt_token_model.freezed.dart';

@Freezed(fromJson: false, toJson: false)
sealed class JwtTokenModel with _$JwtTokenModel {
  const JwtTokenModel._();

  const factory JwtTokenModel({
    required String accessToken,
    @Default(21600) int expiresIn,
  }) = _JwtTokenModel;

  factory JwtTokenModel.fromJson(Map<String, dynamic> json) {
    final accessToken = json['access_token'] ?? json['token'];
    if (accessToken is! String || accessToken.isEmpty) {
      throw const FormatException('JWT response has no access token.');
    }

    final expiresIn = json['expires_in'];
    if (expiresIn != null && (expiresIn is! int || expiresIn <= 0)) {
      throw const FormatException('JWT response has an invalid expires_in.');
    }

    return JwtTokenModel(
      accessToken: accessToken,
      expiresIn: expiresIn as int? ?? 21600,
    );
  }

  bool get hasExpired => DateTime.now().millisecondsSinceEpoch > expiresIn;
}
