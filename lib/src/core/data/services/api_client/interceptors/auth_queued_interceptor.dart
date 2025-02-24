import 'dart:async';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/services/api_client/enum/http_method_enum.dart';
import 'package:grodno_sto/src/features/auth/data/datasources/local_datasource/user_jwt_token_storage_impl.dart';
import 'package:grodno_sto/src/features/auth/data/models/jwt_token_model/jwt_token_model.dart';

final class AuthQueuedInterceptor extends QueuedInterceptor {
  final UserJwtTokenStorageImpl _userJwtTokenStorage;

  AuthQueuedInterceptor() : _userJwtTokenStorage = UserJwtTokenStorageImpl() {
    // if (kDebugMode) {
    //   _dio.interceptors.addAll([LogInterceptor(requestBody: true)]);
    // }
  }

  @override
  Future<void> onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final jwtToken = await _userJwtTokenStorage.getJwtToken();

    if (jwtToken == null) {
      await _performLogout();

      // Создание кастомной ошибки dio.
      options.extra['tokenErrorType'] = 'ERR_TOKEN_NOT_FOUND_IN_LOCAL_STORAGE';
      final error = DioException(
        requestOptions: options,
        error: 'ERR_TOKEN_NOT_FOUND_IN_LOCAL_STORAGE',
      );
      return handler.reject(error);
    }

    if (!jwtToken.hasExpired) {
      options.headers['Authorization'] = 'Bearer ${jwtToken.accessToken}';
      log('Auth without refresh token');
      return handler.next(options);
    }

    print('Refreshing token');

    final refreshedJwtToken = await _getRefreshedJwtToken(jwtToken.accessToken);

    if (refreshedJwtToken != null) {
      // Добавление access token в заголовок запроса.
      options.headers['Authorization'] =
          'Bearer ${refreshedJwtToken.accessToken}';

      log('Auth with refresh token');

      return handler.next(options);
    } else {
      // Создание кастомной ошибки dio.
      options.extra['tokenErrorType'] = 'ERR_UPDATE_ACCESS_TOKEN_FAILED';
      final error = DioException(requestOptions: options);
      return handler.reject(error);
    }
  }

  @override
  Future<void> onError(
      DioException err, ErrorInterceptorHandler handler) async {
    final statusCode = err.response?.statusCode;
    final path = err.requestOptions.path;
    print(path);
    final allowedEndpoints = ['auth/login', 'auth/email/verify'];
    print('total status code:  $statusCode');
    if (statusCode == 401 &&
        allowedEndpoints.any((endpoint) => path.contains(endpoint))) {
      print('fssfaf');
      return handler.next(err);
    } else if (statusCode == 500) {
      await _performLogout();
      log('statusCode: $statusCode, user is not authorized');
      err.requestOptions.extra['tokenErrorType'] = 'ERR_INVALID_ACCESS_TOKEN';
    }

    return handler.next(err);
  }

  Future<JwtTokenModel?> _getRefreshedJwtToken(String oldAccessToken) async {
    try {
      final Response response = await Dio().request(
        ApiUrlsConstant.baseApiUrl +
            ApiUrlsConstant.auth +
            ApiUrlsConstant.refreshToken,
        options: Options(
          method: HttpMethodsEnum.post.name,
          headers: <String, dynamic>{
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $oldAccessToken'
          },
        ),
      );

      if (response.statusCode == 200 && response.data != null) {
        final JwtTokenModel newJwtToken = JwtTokenModel.fromJson(response.data);

        await _userJwtTokenStorage.setJwtToken(newJwtToken);

        return newJwtToken;
      }

      return null;
    } on DioException catch (dioError) {
      if (dioError.response != null) {
        final statusCode = dioError.response?.statusCode;
        if (statusCode == 500) {
          await _performLogout();
          log('statusCode: $statusCode, user is not authorized');
          return null;
        }
      }
      log('Исключение! Файл auth_queued_interceptor.dart, метод $_getRefreshedJwtToken, 114 строка\n$dioError');
      return null;
    } catch (e) {
      log('Исключение! Файл auth_queued_interceptor.dart, метод $_getRefreshedJwtToken, 117 строка\n$e');
      return null;
    }
  }

  Future<void> _performLogout() async {
    await _userJwtTokenStorage.deleteJwtToken();
  }
}
