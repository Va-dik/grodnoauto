import 'dart:async';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/services/api_client/enum/http_method_enum.dart';
import 'package:grodno_sto/src/features/auth/data/datasources/local_datasource/user_jwt_token_storage_impl.dart';
import 'package:grodno_sto/src/features/auth/data/models/jwt_token_model/jwt_token_model.dart';
import 'package:grodno_sto/src/features/auth/data/utils/auth_response_diagnostics.dart';

final class AuthQueuedInterceptor extends QueuedInterceptor {
  final UserJwtTokenStorageImpl _userJwtTokenStorage;

  /// Один refresh на все параллельные запросы, а не по одному на каждый 401.
  Future<JwtTokenModel?>? _refreshFuture;

  AuthQueuedInterceptor() : _userJwtTokenStorage = UserJwtTokenStorageImpl() {
    // if (kDebugMode) {
    //   _dio.interceptors.addAll([LogInterceptor(requestBody: true)]);
    // }
  }

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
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
      log(
        'Auth token state (expired: false, '
        'expires at: ${DateTime.fromMillisecondsSinceEpoch(jwtToken.expiresIn).toIso8601String()}, '
        'stored refresh token: unavailable)',
      );
      return handler.next(options);
    }

    log(
      'Auth token state (expired: true, '
      'expired at: ${DateTime.fromMillisecondsSinceEpoch(jwtToken.expiresIn).toIso8601String()}, '
      'stored refresh token: unavailable)',
    );
    log('Refreshing access token');

    final refreshedJwtToken = await _refreshOnce(jwtToken.accessToken);

    if (refreshedJwtToken != null) {
      // Добавление access token в заголовок запроса.
      options.headers['Authorization'] =
          'Bearer ${refreshedJwtToken.accessToken}';

      log('Auth with refresh token');

      return handler.next(options);
    } else {
      // Refresh не помог, токен уже удалён в _getRefreshedJwtToken:
      // приложение должно уйти в гостевое состояние, а не остаться
      // «авторизованным» без токена.
      _userJwtTokenStorage.notifySessionExpired();
      // Создание кастомной ошибки dio.
      options.extra['tokenErrorType'] = 'ERR_UPDATE_ACCESS_TOKEN_FAILED';
      final error = DioException(requestOptions: options);
      return handler.reject(error);
    }
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final statusCode = err.response?.statusCode;
    if (statusCode != 401) {
      return handler.next(err);
    }

    final options = err.requestOptions;
    final authorization = options.headers['Authorization'];
    final hadToken =
        authorization is String && authorization.startsWith('Bearer ');

    // Запрос без токена (гостевой) и сам refresh повторно не рефрешим:
    // сессии, которую можно потерять, у них нет.
    if (!hadToken ||
        options.extra['authRetried'] == true ||
        options.path.endsWith(ApiUrlsConstant.refreshToken)) {
      log('statusCode: $statusCode, user is not authorized');
      options.extra['tokenErrorType'] = 'ERR_INVALID_ACCESS_TOKEN';
      return handler.next(err);
    }

    final oldAccessToken = authorization.substring('Bearer '.length);

    // Параллельный запрос мог уже обновить токен, пока этот ждал очереди:
    // тогда просто повторяем с актуальным токеном, без второго refresh.
    final storedToken = await _userJwtTokenStorage.getJwtToken();
    final JwtTokenModel? tokenForRetry;
    if (storedToken != null &&
        storedToken.accessToken != oldAccessToken &&
        !storedToken.hasExpired) {
      tokenForRetry = storedToken;
    } else {
      tokenForRetry = await _refreshOnce(oldAccessToken);
    }

    if (tokenForRetry == null) {
      // Refresh не удался, токен уже удалён: уходим в гостя.
      log('statusCode: $statusCode, refresh failed, session expired');
      options.extra['tokenErrorType'] = 'ERR_INVALID_ACCESS_TOKEN';
      _userJwtTokenStorage.notifySessionExpired();
      return handler.next(err);
    }

    try {
      final response = await _retryRequest(options, tokenForRetry.accessToken);
      return handler.resolve(response);
    } on DioException catch (retryError) {
      if (retryError.response?.statusCode == 401) {
        // Даже свежий токен сервер не принял — сессия мертва.
        await _expireSession();
        retryError.requestOptions.extra['tokenErrorType'] =
            'ERR_INVALID_ACCESS_TOKEN';
      }
      return handler.next(retryError);
    }
  }

  Future<JwtTokenModel?> _getRefreshedJwtToken(String oldAccessToken) async {
    final refreshUri =
        ApiUrlsConstant.baseApiUrl +
        ApiUrlsConstant.auth +
        ApiUrlsConstant.refreshToken;
    log(
      'JWT refresh request '
      '(method: POST, path: $refreshUri, '
      'authorization: Bearer token, access token length: '
      '${oldAccessToken.length})',
    );
    try {
      final Response response = await Dio(
        BaseOptions(
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 30),
          sendTimeout: const Duration(seconds: 30),
        ),
      ).request(
        refreshUri,
        options: Options(
          method: HttpMethodsEnum.post.name,
          headers: <String, dynamic>{
            'Accept': 'application/json',
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $oldAccessToken',
          },
        ),
      );
      log(
        'JWT refresh response (status: ${response.statusCode}): '
        '${AuthResponseDiagnostics.summarize(response.data)}',
      );

      if (response.statusCode == 200 && response.data != null) {
        final JwtTokenModel newJwtToken = JwtTokenModel.fromJson(response.data);

        await _userJwtTokenStorage.setJwtToken(newJwtToken);

        return newJwtToken;
      }

      await _performLogout();
      return null;
    } on DioException catch (dioError) {
      final statusCode = dioError.response?.statusCode;
      final redirectLocation = dioError.response?.headers.value('location');
      await _performLogout();
      log(
        'JWT refresh failed '
        '(status: $statusCode, location: ${redirectLocation ?? 'none'}, '
        'content-type: ${dioError.response?.headers.value('content-type') ?? 'none'}, '
        'header names: ${dioError.response?.headers.map.keys.toList() ?? const []}, '
        'body: ${AuthResponseDiagnostics.summarize(dioError.response?.data)}); '
        'local token removed',
      );
      return null;
    } catch (error, stackTrace) {
      await _performLogout();
      log(
        'Unexpected JWT refresh failure',
        error: error,
        stackTrace: stackTrace,
      );
      return null;
    }
  }

  /// Refresh с дедупликацией: параллельные 401 ждут один и тот же Future.
  Future<JwtTokenModel?> _refreshOnce(String oldAccessToken) {
    return _refreshFuture ??= _getRefreshedJwtToken(oldAccessToken)
        .whenComplete(() => _refreshFuture = null);
  }

  /// Повтор исходного запроса с новым токеном.
  ///
  /// Отдельный Dio без интерцепторов: повтор через основной Dio встал бы
  /// в очередь QueuedInterceptor позади текущего onError и задедлочился.
  /// Флаг authRetried в extra страхует от повторного refresh по кругу.
  Future<Response<dynamic>> _retryRequest(
    RequestOptions options,
    String accessToken,
  ) {
    options.headers['Authorization'] = 'Bearer $accessToken';
    options.extra['authRetried'] = true;
    final data = options.data;
    if (data is FormData) {
      // FormData после первой отправки финализирована, нужен клон.
      options.data = data.clone();
    }
    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
      ),
    );
    return dio.fetch<dynamic>(options);
  }

  /// Токен мёртв окончательно: удалить и увести приложение в гостя.
  Future<void> _expireSession() async {
    await _performLogout();
    _userJwtTokenStorage.notifySessionExpired();
  }

  Future<void> _performLogout() async {
    await _userJwtTokenStorage.deleteJwtToken();
  }
}
