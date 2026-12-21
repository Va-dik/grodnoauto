import 'dart:async';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/auth/data/datasources/remote/auth_remote_datasource.dart';
import 'package:grodno_sto/src/features/auth/data/dto/auth_request_dto.dart';
import 'package:grodno_sto/src/features/auth/data/dto/auth_response_dto.dart';
import 'package:grodno_sto/src/features/auth/data/dto/user_dto.dart';
import 'package:grodno_sto/src/features/auth/data/models/jwt_token_model/jwt_token_model.dart';
import 'package:grodno_sto/src/features/auth/data/datasources/local_datasource/user_jwt_token_storage_impl.dart';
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
      final userEntity = user.toEntity();
      // checkAuth=authenticated: разрешение на пуши + токен на сервер.
      unawaited(PushNotificationService.instance.syncToken());
      return Result.success(data: userEntity);
    } catch (error, stackTrace) {
      log('Failed to load current user', error: error, stackTrace: stackTrace);
      return const Result.failure(
        message: 'Не удалось получить данные пользователя.',
      );
    }
  }

  @override
  Future<Result<bool>> logout() async {
    final tokenAtStart = await _tokenStorage.getJwtToken();
    try {
      // Токен устройства удаляем с сервера, пока JWT ещё жив.
      await PushNotificationService.instance.unregisterToken();
      await _remoteDataSource.logout();
      return const Result.success(data: true);
    } catch (error, stackTrace) {
      log('Failed to logout', error: error, stackTrace: stackTrace);
      return const Result.failure(message: 'Не удалось выйти из аккаунта.');
    } finally {
      // Удаляем только токен, с которым начинался logout: медленный
      // выход не должен сносить сессию успевшего войти пользователя.
      final current = await _tokenStorage.getJwtToken();
      if (current?.accessToken == tokenAtStart?.accessToken) {
        await _tokenStorage.deleteJwtToken();
      }
    }
  }

  Future<Result<bool>> _runCodeRequest(Future<void> Function() request) async {
    try {
      await request();
      return const Result.success(data: true);
    } on DioException catch (error, stackTrace) {
      // Тело ответа не логируем: там могут быть персональные данные.
      log(
        'Auth code request rejected '
        '(status: ${error.response?.statusCode}, type: ${error.type})',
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
    final userMessage = _userFacingServerMessage(serverMessage);
    if (userMessage != null) {
      return userMessage;
    }
    final statusCode = error.response?.statusCode;
    if (statusCode == 404) {
      return 'Не удалось найти аккаунт для этого номера.';
    }
    if (statusCode == 403) {
      return 'Аккаунт заблокирован. Обратитесь в сервис.';
    }
    if (statusCode == 409) {
      return 'Номер уже зарегистрирован. Попробуйте войти.';
    }
    if (statusCode == 422) {
      return 'Проверьте номер телефона и попробуйте ещё раз.';
    }
    if (statusCode == 429) {
      return 'Слишком много попыток. Подождите и попробуйте ещё раз.';
    }
    return 'Не удалось отправить код. Проверьте подключение и попробуйте ещё раз.';
  }

  /// Серверный message показываем, только если он похож на текст для
  /// пользователя: русский, короткий, без следов исключений. Сырой
  /// английский/технический текст Laravel пользователю не отдаём.
  String? _userFacingServerMessage(Object? message) {
    if (message is! String) return null;
    final text = message.trim();
    if (text.isEmpty || text.length > 200) return null;
    if (!RegExp(r'[а-яА-ЯёЁ]').hasMatch(text)) return null;
    final lower = text.toLowerCase();
    const technicalMarkers = [
      'exception',
      'stack trace',
      'sqlstate',
      '<html',
      'unauthenticated',
      'validation',
    ];
    if (technicalMarkers.any(lower.contains)) return null;
    return text;
  }

  Future<Result<AuthSession>> _verify(
    Future<AuthResponseDto> Function() request,
  ) async {
    try {
      final response = await request();

      // HTTP 200 с success:false — отказ бэка, обычно неверный код.
      if (response.success == false) {
        return Result.failure(
          message:
              _userFacingServerMessage(response.message) ??
              'Неверный или истёкший код.',
        );
      }

      final token = response.token ?? response.authorisation?.token;
      final user = response.user;

      if (token == null || token.isEmpty || user == null) {
        return const Result.failure(message: 'Некорректный ответ сервера.');
      }

      // Конвертируем пользователя ДО сохранения токена: если ответ битый,
      // сессия не должна остаться сохранённой при показанной ошибке.
      final userEntity = user.toEntity();
      // Срок жизни из ответа бэка, если прислал; иначе дефолт модели.
      final ttlSeconds = _tokenTtlSeconds(response);
      await _tokenStorage.setJwtToken(
        ttlSeconds == null
            ? JwtTokenModel(accessToken: token)
            : JwtTokenModel(accessToken: token, expiresIn: ttlSeconds),
      );
      // Вход/регистрация успешны: разрешение на пуши + токен на сервер.
      unawaited(PushNotificationService.instance.syncToken());

      return Result.success(
        data: AuthSession(token: token, user: userEntity),
      );
    } on DioException catch (error, stackTrace) {
      log(
        'Verify auth code rejected '
        '(status: ${error.response?.statusCode}, type: ${error.type})',
        stackTrace: stackTrace,
      );
      return Result.failure(message: _verifyErrorMessage(error));
    } catch (error, stackTrace) {
      // Битый JSON, неожиданная форма ответа и т.п. — не «неверный код».
      log('Failed to verify auth code', error: error, stackTrace: stackTrace);
      return const Result.failure(
        message: 'Некорректный ответ сервера. Попробуйте ещё раз позже.',
      );
    }
  }

  String _verifyErrorMessage(DioException error) {
    final statusCode = error.response?.statusCode;
    final responseData = error.response?.data;
    final serverMessage = responseData is Map
        ? _userFacingServerMessage(responseData['message'])
        : null;

    if (statusCode == 429) {
      return serverMessage ??
          'Слишком много попыток. Подождите немного и попробуйте ещё раз.';
    }
    // Ответ бэка о самом коде: неверный/истёкший/не подходит к номеру.
    if (statusCode == 400 ||
        statusCode == 401 ||
        statusCode == 403 ||
        statusCode == 404 ||
        statusCode == 422) {
      return serverMessage ?? 'Неверный или истёкший код.';
    }
    if (statusCode != null && statusCode >= 500) {
      return 'Сервер временно недоступен. Попробуйте ещё раз позже.';
    }
    // Нет ответа: сеть, таймаут, обрыв — код при этом может быть верным.
    return 'Не удалось проверить код. Проверьте подключение '
        'и попробуйте ещё раз.';
  }

  /// TTL токена в секундах из expires_in/expires (верхний уровень или
  /// authorisation). Непонятное/неразумное значение игнорируем — тогда
  /// сработает дефолтный срок модели.
  int? _tokenTtlSeconds(AuthResponseDto response) {
    for (final candidate in [
      response.expiresIn,
      response.authorisation?.expiresIn,
    ]) {
      if (candidate != null && _isReasonableTtl(candidate)) {
        return candidate;
      }
    }
    for (final candidate in [response.expires, response.authorisation?.expires]) {
      final ttl = _ttlFromExpires(candidate);
      if (ttl != null) return ttl;
    }
    return null;
  }

  bool _isReasonableTtl(int seconds) =>
      seconds > 0 && seconds <= 366 * 24 * 60 * 60;

  int? _ttlFromExpires(Object? value) {
    if (value == null) return null;

    int? numeric;
    if (value is num) {
      numeric = value.toInt();
    } else if (value is String) {
      numeric = int.tryParse(value.trim());
    }
    if (numeric != null) {
      // Маленькое число — TTL в секундах, большое — unix-время истечения
      // (секунды или миллисекунды).
      if (_isReasonableTtl(numeric)) return numeric;
      final nowSeconds = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      final expiresSeconds = numeric > 100000000000
          ? numeric ~/ 1000
          : numeric;
      final ttl = expiresSeconds - nowSeconds;
      return _isReasonableTtl(ttl) ? ttl : null;
    }

    if (value is String) {
      final expiresAt = DateTime.tryParse(value.trim());
      if (expiresAt != null) {
        final ttl = expiresAt.difference(DateTime.now()).inSeconds;
        return _isReasonableTtl(ttl) ? ttl : null;
      }
    }
    return null;
  }
}
