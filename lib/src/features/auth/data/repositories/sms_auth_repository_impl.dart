import 'dart:async';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/auth/data/datasources/remote/auth_remote_datasource.dart';
import 'package:grodno_sto/src/features/auth/data/dto/auth_request_dto.dart';
import 'package:grodno_sto/src/features/auth/data/dto/auth_response_dto.dart';
import 'package:grodno_sto/src/features/auth/data/models/jwt_token_model/jwt_token_model.dart';
import 'package:grodno_sto/src/features/auth/data/datasources/local_datasource/user_jwt_token_storage_impl.dart';
import 'package:grodno_sto/src/features/auth/data/dto/user_dto.dart';
import 'package:grodno_sto/src/features/auth/domain/entities/auth_session.dart';
import 'package:grodno_sto/src/features/auth/domain/repositories/auth_repository.dart';
import 'package:grodno_sto/src/features/notifications/push/push_notification_service.dart';

final class SmsAuthRepositoryImpl implements AuthRepository {
  SmsAuthRepositoryImpl({
    required this._remoteDataSource,
    required this._tokenStorage,
  });

  final AuthRemoteDataSource _remoteDataSource;
  final UserJwtTokenStorageImpl _tokenStorage;

  @override
  Future<Result<bool>> requestLoginCode(LoginRequestDto request) =>
      _runCodeRequest(() => _remoteDataSource.requestLoginCode(request));

  @override
  Future<Result<bool>> requestRegistrationCode(RegisterRequestDto request) =>
      _runCodeRequest(() => _remoteDataSource.requestRegistrationCode(request));

  @override
  Future<Result<AuthSession>> verifyLogin(VerifyCodeRequestDto request) =>
      _verify(() => _remoteDataSource.verifyLogin(request));

  @override
  Future<Result<AuthSession>> verifyRegistration(
    VerifyCodeRequestDto request,
  ) => _verify(() => _remoteDataSource.verifyRegistration(request));

  @override
  Future<Result<bool>> resendCode(ResendCodeRequestDto request) =>
      _runCodeRequest(() => _remoteDataSource.resendCode(request));

  @override
  Future<Result<UserEntity>> getCurrentUser() async {
    try {
      final token = await _tokenStorage.getJwtToken();
      if (token == null) {
        return const Result.failure(message: 'Пользователь не авторизован.');
      }
      
      final user = await _remoteDataSource.getCurrentUser();
      // checkAuth=authenticated: разрешение на пуши + токен на сервер.
      unawaited(PushNotificationService.instance.syncToken());
      return Result.success(data: user.toEntity());
    } catch (error, stackTrace) {
      log('Failed to load current user', error: error, stackTrace: stackTrace);
      return const Result.failure(
        message: 'Не удалось получить данные пользователя.',
      );
    }
  }

  @override
  Future<Result<bool>> logout() async {
    try {
      // Токен устройства удаляем с сервера, пока JWT ещё жив.
      await PushNotificationService.instance.unregisterToken();
      await _remoteDataSource.logout();
      return const Result.success(data: true);
    } catch (error, stackTrace) {
      log('Failed to logout', error: error, stackTrace: stackTrace);
      return const Result.failure(message: 'Не удалось выйти из аккаунта.');
    } finally {
      await _tokenStorage.deleteJwtToken();
    }
  }

  Future<Result<bool>> _runCodeRequest(Future<void> Function() request) async {
    try {
      await request();
      return const Result.success(data: true);
    } on DioException catch (error, stackTrace) {
      log(
        'Auth code request rejected',
        error: error.response?.data,
        stackTrace: stackTrace,
      );
      return Result.failure(message: _codeRequestErrorMessage(error));
    } catch (error, stackTrace) {
      log('Failed to request auth code', error: error, stackTrace: stackTrace);
      return const Result.failure(message: 'Не удалось отправить код.');
    }
  }

  String _codeRequestErrorMessage(DioException error) {
    final responseData = error.response?.data;
    final status = responseData is Map ? responseData['status'] : null;
    final serverMessage = responseData is Map ? responseData['message'] : null;

    if (status == 'userNotFound') {
      return 'Пользователь с таким номером не найден. Зарегистрируйтесь.';
    }
    if (status == 'userExists') {
      return 'Номер уже зарегистрирован. Попробуйте войти.';
    }
    if (serverMessage is String && serverMessage.trim().isNotEmpty) {
      return serverMessage;
    }
    if (error.response?.statusCode == 404) {
      return 'Не удалось найти аккаунт для этого номера.';
    }
    return 'Не удалось отправить код. Проверьте подключение и попробуйте ещё раз.';
  }

  Future<Result<AuthSession>> _verify(
    Future<AuthResponseDto> Function() request,
  ) async {
    try {
      final response = await request();
      final token = response.token ?? response.authorisation?.token;
      final user = response.user;

      if (token == null || user == null) {
        return const Result.failure(message: 'Некорректный ответ сервера.');
      }

      await _tokenStorage.setJwtToken(JwtTokenModel(accessToken: token));
      // Вход/регистрация успешны: разрешение на пуши + токен на сервер.
      unawaited(PushNotificationService.instance.syncToken());

      return Result.success(
        data: AuthSession(token: token, user: user.toEntity()),
      );
    } catch (error, stackTrace) {
      log('Failed to verify auth code', error: error, stackTrace: stackTrace);
      return const Result.failure(message: 'Неверный или истёкший код.');
    }
  }
}
