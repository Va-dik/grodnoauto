import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/api_client/enum/http_method_enum.dart';
import 'package:grodno_sto/src/features/auth/data/dto/auth_request_dto.dart';
import 'package:grodno_sto/src/features/auth/data/dto/auth_response_dto.dart';
import 'package:grodno_sto/src/features/auth/data/dto/user_dto.dart';
import 'package:grodno_sto/src/features/auth/data/utils/auth_response_diagnostics.dart';

abstract interface class AuthRemoteDataSource {
  Future<void> requestLoginCode(LoginRequestDto request);

  Future<void> requestRegistrationCode(RegisterRequestDto request);

  Future<AuthResponseDto> verifyLogin(VerifyCodeRequestDto request);

  Future<AuthResponseDto> verifyRegistration(VerifyCodeRequestDto request);

  Future<void> resendCode(ResendCodeRequestDto request);

  Future<UserDto> getCurrentUser();

  Future<void> logout();
}

final class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl({required this._apiClient});

  final ApiClient _apiClient;

  @override
  Future<void> requestLoginCode(LoginRequestDto request) async {
    final response = await _apiClient.request(
      endpoint: ApiUrlsConstant.auth + ApiUrlsConstant.signIn,
      method: HttpMethodsEnum.post,
      body: request.toJson(),
    );
    _ensureSuccess(response);
  }

  @override
  Future<void> requestRegistrationCode(RegisterRequestDto request) async {
    final response = await _apiClient.request(
      endpoint: ApiUrlsConstant.auth + ApiUrlsConstant.signUp,
      method: HttpMethodsEnum.post,
      body: request.toJson(),
    );
    _ensureSuccess(response);
  }

  @override
  Future<AuthResponseDto> verifyLogin(VerifyCodeRequestDto request) async {
    final response = await _apiClient.request(
      endpoint: ApiUrlsConstant.auth + ApiUrlsConstant.signInVerify,
      method: HttpMethodsEnum.post,
      body: request.toJson(),
    );
    log(
      'Login verification response '
      '(status: ${response.statusCode}): '
      '${AuthResponseDiagnostics.summarize(response.data)}',
    );
    return AuthResponseDto.fromJson(_responseMap(response.data));
  }

  @override
  Future<AuthResponseDto> verifyRegistration(
    VerifyCodeRequestDto request,
  ) async {
    final response = await _apiClient.request(
      endpoint: ApiUrlsConstant.auth + ApiUrlsConstant.signUpVerify,
      method: HttpMethodsEnum.post,
      body: request.toJson(),
    );
    log(
      'Registration verification response '
      '(status: ${response.statusCode}): '
      '${AuthResponseDiagnostics.summarize(response.data)}',
    );
    return AuthResponseDto.fromJson(_responseMap(response.data));
  }

  @override
  Future<void> resendCode(ResendCodeRequestDto request) async {
    final response = await _apiClient.request(
      endpoint: ApiUrlsConstant.auth + ApiUrlsConstant.resendCode,
      method: HttpMethodsEnum.post,
      body: request.toJson(),
    );
    _ensureSuccess(response);
  }

  @override
  Future<UserDto> getCurrentUser() async {
    final response = await _apiClient.request(
      endpoint: ApiUrlsConstant.auth + ApiUrlsConstant.me,
      method: HttpMethodsEnum.get,
      requiresAuth: true,
    );
    return UserDto.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<void> logout() async {
    await _apiClient.request(
      endpoint: ApiUrlsConstant.auth + ApiUrlsConstant.logout,
      method: HttpMethodsEnum.post,
      requiresAuth: true,
    );
  }

  /// HTTP 200 с `success: false` — это отказ бэка (например, код не
  /// отправлен), а не успех. Бросаем DioException с исходным ответом,
  /// чтобы репозиторий достал из него status/message как из обычной
  /// ошибки. Ответ без поля success считаем успехом, как раньше.
  void _ensureSuccess(Response response) {
    final data = response.data;
    if (data is Map && data['success'] == false) {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        type: DioExceptionType.badResponse,
      );
    }
  }

  Map<String, dynamic> _responseMap(Object? data) {
    if (data is Map<String, dynamic>) return data;
    if (data is Map) return Map<String, dynamic>.from(data);
    throw const FormatException('Auth response is not a JSON object');
  }
}
