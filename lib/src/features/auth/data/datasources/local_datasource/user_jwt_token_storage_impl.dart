import 'dart:async';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:grodno_sto/src/core/components/constants/keys/keys_constant.dart';
import 'package:grodno_sto/src/features/auth/data/interfaces/i_user_jwt_token_local_storage.dart';
import 'package:grodno_sto/src/features/auth/data/models/jwt_token_model/jwt_token_model.dart';

final class UserJwtTokenStorageImpl implements IUserJwtTokenStorage {
  UserJwtTokenStorageImpl._internal()
      : _storage = const FlutterSecureStorage();

  static final UserJwtTokenStorageImpl _instance =
      UserJwtTokenStorageImpl._internal();

  factory UserJwtTokenStorageImpl() => _instance;

  final FlutterSecureStorage _storage;

  final StreamController<void> _sessionExpiredController =
      StreamController<void>.broadcast();

  /// Сессия окончательно истекла: refresh не помог, токен удалён.
  /// Слушает SmsAuthBloc и переводит приложение в гостевое состояние.
  Stream<void> get sessionExpired => _sessionExpiredController.stream;

  void notifySessionExpired() {
    if (!_sessionExpiredController.isClosed) {
      _sessionExpiredController.add(null);
    }
  }

  @override
  Future<void> setJwtToken(JwtTokenModel newToken) async {
    await _storage.write(
      key: KeysConstant.jwtAccessTokenStorageKey,
      value: newToken.accessToken,
    );

    final expirationTime = DateTime.now()
        .add(Duration(seconds: newToken.expiresIn))
        .millisecondsSinceEpoch;

    await _storage.write(
      key: KeysConstant.jwtTokenExpiresInKey,
      value: expirationTime.toString(),
    );
  }

  @override
  Future<JwtTokenModel?> getJwtToken() async {
    final accessToken =
        await _storage.read(key: KeysConstant.jwtAccessTokenStorageKey);
    final expiresInString =
        await _storage.read(key: KeysConstant.jwtTokenExpiresInKey);
    final expiresIn =
        expiresInString != null ? int.parse(expiresInString) : null;

    if (accessToken == null || expiresIn == null) {
      return null;
    }
    return JwtTokenModel(accessToken: accessToken, expiresIn: expiresIn);
  }

  @override
  Future<void> deleteJwtToken() async {
    await _storage.delete(key: KeysConstant.jwtAccessTokenStorageKey);
    await _storage.delete(key: KeysConstant.jwtTokenExpiresInKey);
  }
}
