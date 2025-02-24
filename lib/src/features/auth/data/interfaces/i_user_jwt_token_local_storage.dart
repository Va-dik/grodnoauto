import 'package:grodno_sto/src/features/auth/data/models/jwt_token_model/jwt_token_model.dart';

abstract interface class IUserJwtTokenStorage {
  Future<void> setJwtToken(JwtTokenModel newToken);
  Future<JwtTokenModel?> getJwtToken();
  Future<void> deleteJwtToken();
}
