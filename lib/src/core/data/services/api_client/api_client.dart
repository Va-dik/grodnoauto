import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/services/api_client/enum/http_method_enum.dart';
import 'package:grodno_sto/src/core/data/services/api_client/interceptors/auth_queued_interceptor.dart';

final class ApiClient {
  static final ApiClient _instance = ApiClient._internal();
  factory ApiClient() => _instance;

  static final BaseOptions _baseOptions = BaseOptions(
    baseUrl: ApiUrlsConstant.baseApiUrl,
    contentType: 'application/json',
    headers: {'accept': 'application/json'},
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 30),
    sendTimeout: const Duration(seconds: 30),
  );

  final Dio _authUserDio;
  final Dio _withoutAuthDio;

  ApiClient._internal()
    : _withoutAuthDio = Dio(_baseOptions),
      _authUserDio = Dio(_baseOptions)
        ..interceptors.addAll([AuthQueuedInterceptor()]);

  Future<Response> request({
    required String endpoint,
    required HttpMethodsEnum method,
    Map<String, dynamic>? queryParameters,
    Object? body,
    String? contentType,
    ResponseType? responseType,
    ProgressCallback? onReceiveProgress,
    bool requiresAuth = false,
  }) async {
    try {
      final Response response =
          await (requiresAuth ? _authUserDio : _withoutAuthDio).request(
            endpoint,
            options: Options(
              method: method.name,
              contentType: contentType,
              responseType: responseType,
            ),
            queryParameters: queryParameters,
            data: body,
            onReceiveProgress: onReceiveProgress,
          );

      return response;
    } on DioException catch (e) {
      _handleError(e);
      rethrow;
    }
  }

  void _handleError(DioException error) {
    // Тело ответа не логируем: там могут быть персональные данные.
    // Для диагностики хватает метода, пути, статуса и типа ошибки.
    log(
      'Request failed (method: ${error.requestOptions.method}, '
      'path: ${error.requestOptions.path}, '
      'status: ${error.response?.statusCode}, type: ${error.type})',
    );
  }
}
