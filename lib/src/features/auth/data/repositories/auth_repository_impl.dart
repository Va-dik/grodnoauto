import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/core/data/models/sign_in_model/sign_in_model.dart';
import 'package:grodno_sto/src/core/data/models/sign_up_model/sign_up_model.dart';
import 'package:grodno_sto/src/core/data/models/user_model/user_model.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/api_client/enum/http_method_enum.dart';
import 'package:grodno_sto/src/features/auth/data/datasources/local_datasource/user_jwt_token_storage_impl.dart';
import 'package:grodno_sto/src/features/auth/data/interfaces/i_auth_repository.dart';
import 'package:grodno_sto/src/features/auth/data/interfaces/i_user_jwt_token_local_storage.dart';
import 'package:grodno_sto/src/features/auth/data/models/auth_response_model/auth_response_model.dart';

final class AuthRepositoryImpl implements IAuthRepository {
  static final AuthRepositoryImpl _instance = AuthRepositoryImpl._internal();

  factory AuthRepositoryImpl() => _instance;

  AuthRepositoryImpl._internal()
      : _apiClient = ApiClient(),
        _userJwtTokenStorage = UserJwtTokenStorageImpl();

  final ApiClient _apiClient;
  final IUserJwtTokenStorage _userJwtTokenStorage;

  @override
  Future<Result<UserModel>> signIn({required SignInModel signInModel}) async {
    try {
      final Response response = await _apiClient.request(
        endpoint: ApiUrlsConstant.auth + ApiUrlsConstant.signIn,
        method: HttpMethodsEnum.post,
        body: signInModel.toJson(),
      );

      if (response.statusCode == 200) {
        log('Успешная авторизация');

        final AuthResponseModel authResponseModel =
            AuthResponseModel.fromJson(response.data as Map<String, dynamic>);

        if (authResponseModel.jwtToken != null) {
          await _userJwtTokenStorage.setJwtToken(authResponseModel.jwtToken!);

          if (authResponseModel.status.toLowerCase() == 'success') {
            return await getUserDataByToken();
          }
        }
      }
      return const Result.failure(message: 'Ошибка авторизации.');
    } catch (e) {
      log('Исключение! Файл auth_repository.dart, метод $signIn, 51 строка\n$e');
      return const Result.failure(message: 'Ошибка авторизации.');
    }
  }

  @override
  Future<Result<UserModel>> signUp({required SignUpModel signUpModel}) async {
    try {
      final Response response = await _apiClient.request(
        endpoint: ApiUrlsConstant.auth + ApiUrlsConstant.signUp,
        method: HttpMethodsEnum.post,
        body: signUpModel.toJson(),
      );

      if (response.statusCode == 200) {
        log('Успешная регистрация');

        if (response.data['status'] == 'success') {
          final AuthResponseModel authResponseModel =
              AuthResponseModel.fromJson(response.data as Map<String, dynamic>);
          if (authResponseModel.jwtToken != null) {
            await _userJwtTokenStorage.setJwtToken(authResponseModel.jwtToken!);

            return await getUserDataByToken();
          }
        } else if (response.data['status'] == 'userExists') {
          return const Result.failure(
            message: 'Пользователь с таким email уже зарегистрирован.',
          );
        }
      }
      return const Result.failure(message: 'Ошибка регистрации.');
    } catch (e) {
      log('Исключение! Файл auth_repository.dart, метод $signUp, 80 строка\n$e');
      return const Result.failure(message: 'Ошибка регистрации.');
    }
  }

  @override
  Future<Result<String>> signOut() async {
    try {
      final Response response = await _apiClient.request(
        endpoint: ApiUrlsConstant.auth + ApiUrlsConstant.logout,
        method: HttpMethodsEnum.post,
        requiresAuth: true,
      );

      if (response.statusCode == 200 &&
          response.data['message'] == 'Successfully logged out') {
        await _userJwtTokenStorage.deleteJwtToken();
        return const Result.success(data: 'Вы успешно вышли из аккаунта.');
      }

      return const Result.failure(message: 'Не удалось выйти из аккаунта.');
    } catch (e) {
      log('Исключение! Файл auth_repository.dart, метод logout\n$e');
      return const Result.failure(message: 'Не удалось выйти из аккаунта.');
    }
  }

  @override
  Future<Result<UserModel>> emailVerification({
    required String email,
    required String verificationCode,
  }) async {
    try {
      final response = await _apiClient.request(
        endpoint: ApiUrlsConstant.auth + ApiUrlsConstant.emailVerification,
        method: HttpMethodsEnum.post,
        body: {'email': email, 'verification_code': verificationCode},
      );

      if (response.statusCode == 200 &&
          response.data['email_verified'] == true) {
        final userResult = await getUserDataByToken();
        return userResult.when(
          success: (user) => Result.success(data: user),
          failure: (message) => Result.failure(message: message),
        );
      }

      return const Result.failure(message: 'Не удалось верифицировать email.');
    } on DioException catch (e) {
      if (e.response?.statusCode == 401 &&
          e.response?.data['email_verified'] == true) {
        return const Result.failure(message: 'Неверный код верификации.');
      }
      log('Исключение! Файл auth_repository.dart, метод $emailVerification, 140 строка\n$e');
      return const Result.failure(message: 'Ошибка верификации email.');
    }
  }

  @override
  Future<Result<UserModel>> getUserDataByToken() async {
    try {
      final response = await _apiClient.request(
        endpoint: ApiUrlsConstant.auth + ApiUrlsConstant.me,
        method: HttpMethodsEnum.get,
        requiresAuth: true,
      );

      if (response.statusCode == 200) {
        final user = UserModel.fromJson(response.data as Map<String, dynamic>);

        return Result.success(data: user);
      }

      return const Result.failure(message: 'Срок действия токена истек');
    } catch (e) {
      log('Исключение! Файл auth_repository.dart, метод $getUserDataByToken, 133 строка\n$e');
      return const Result.failure(
        message: 'Ошибка получения данных пользователя',
      );
    }
  }

  @override
  Future<Result<String>> resetPassword({required String email}) async {
    try {
      final response = await _apiClient.request(
        endpoint: ApiUrlsConstant.auth + ApiUrlsConstant.resetPassword,
        method: HttpMethodsEnum.post,
        body: {'email': email},
      );

      if (response.statusCode == 200) {
        if (response.data['status'] == 'true') {
          log('Письмо было отправлено Вам на почту');
          return const Result.success(data: 'Пароль отправлен Вам на почту');
        }
        if (response.data['status'] == 'false') {
          log('Такого пользователя не существует');
          return const Result.failure(
            message: 'Данный e-mail не зарегистрирован',
          );
        }
      }
      return const Result.failure(message: 'Такого пользователя не существует');
    } catch (e) {
      log('Исключение! Файл auth_repository.dart, метод $resetPassword, 153 строка\n$e');
      return const Result.failure(
        message: 'Произошла ошибка при сбросе пароля',
      );
    }
  }

  @override
  Future<Result<String>> resendVerificationCode({required String email}) async {
    try {
      final response = await _apiClient.request(
        endpoint: ApiUrlsConstant.auth + ApiUrlsConstant.newVerificationCode,
        method: HttpMethodsEnum.post,
        body: {'email': email},
      );
      if (response.statusCode == 200 && response.data['status'] == 'success') {
        return const Result.success(
          data: 'Новый код был отправлен Вам на почту.',
        );
      }
      return const Result.failure(message: 'Такого пользователя не существует.');
    } catch (e) {
      log('Исключение! Файл auth_repository.dart, метод $resendVerificationCode, 200 строка\n$e');
      return const Result.failure(
        message: 'Произошла ошибка при отправке нового кода.',
      );
    }
  }
}
