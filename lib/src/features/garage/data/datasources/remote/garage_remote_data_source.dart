import 'package:dio/dio.dart';
import 'package:file_saver/file_saver.dart';
import 'package:flutter/foundation.dart';
import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/api_client/enum/http_method_enum.dart';
import 'package:grodno_sto/src/features/garage/data/dto/garage_car_dto.dart';
import 'package:grodno_sto/src/features/garage/data/dto/garage_car_update_request_dto.dart';
import 'package:grodno_sto/src/features/garage/data/dto/service_history_dto.dart';

abstract interface class GarageRemoteDataSource {
  Future<GarageListResponseDto> getGarage();

  Future<GarageCarResponseDto> getCar({required int id});

  Future<List<ServiceHistoryEntryDto>> getServiceHistory({required String vin});

  Future<void> downloadServiceHistoryReport({
    required String file,
    required ProgressCallback onProgress,
  });

  Future<GarageActionResponseDto> addCar({required String vin});

  Future<GarageActionResponseDto> updateCar({
    required int id,
    required GarageCarUpdateRequestDto request,
  });

  Future<GarageActionResponseDto> deleteCar({required int id});
}

final class GarageRemoteDataSourceImpl implements GarageRemoteDataSource {
  GarageRemoteDataSourceImpl({required this.apiClient});

  final ApiClient apiClient;

  @override
  Future<GarageListResponseDto> getGarage() async {
    final response = await apiClient.request(
      endpoint: ApiUrlsConstant.profileGarage,
      method: HttpMethodsEnum.get,
      requiresAuth: true,
    );
    return GarageListResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }

  @override
  Future<GarageCarResponseDto> getCar({required int id}) async {
    final response = await apiClient.request(
      endpoint: '${ApiUrlsConstant.profileGarage}/$id',
      method: HttpMethodsEnum.get,
      requiresAuth: true,
    );
    return GarageCarResponseDto.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<List<ServiceHistoryEntryDto>> getServiceHistory({
    required String vin,
  }) async {
    final response = await apiClient.request(
      endpoint: ApiUrlsConstant.profileGarageHistory,
      method: HttpMethodsEnum.get,
      queryParameters: {'VIN': vin},
      requiresAuth: true,
    );
    return ServiceHistoryResponseDto.fromJson(response.data).data;
  }

  @override
  Future<void> downloadServiceHistoryReport({
    required String file,
    required ProgressCallback onProgress,
  }) async {
    final reportUri = _serviceHistoryReportUri(file);
    final response = await apiClient.request(
      endpoint: reportUri.toString(),
      method: HttpMethodsEnum.get,
      responseType: ResponseType.bytes,
      onReceiveProgress: onProgress,
    );
    final responseBytes = response.data;
    if (responseBytes is! List<int> || responseBytes.isEmpty) {
      throw const FormatException('Отчёт пуст или имеет неверный формат.');
    }

    final filename = reportUri.pathSegments.last;
    final decodedFilename = Uri.decodeComponent(filename);
    final extensionIndex = decodedFilename.lastIndexOf('.');
    final extension = extensionIndex > 0
        ? decodedFilename.substring(extensionIndex + 1)
        : '';
    final name = extensionIndex > 0
        ? decodedFilename.substring(0, extensionIndex)
        : decodedFilename;
    final bytes = Uint8List.fromList(responseBytes);

    final savedPath = defaultTargetPlatform == TargetPlatform.iOS
        ? await FileSaver.instance.saveFile(
            name: name,
            bytes: bytes,
            fileExtension: extension,
            mimeType: MimeType.other,
          )
        : await FileSaver.instance.saveToDownloads(
            name: name,
            bytes: bytes,
            fileExtension: extension,
            mimeType: MimeType.other,
          );
    if (savedPath == null || savedPath.isEmpty) {
      throw StateError('Не удалось сохранить отчёт.');
    }
  }

  Uri _serviceHistoryReportUri(String file) {
    final path = file.trim();
    final fileUri = Uri.tryParse(path);
    if (fileUri == null || path.isEmpty) {
      throw const FormatException('Ссылка на отчёт не указана.');
    }
    if (fileUri.hasScheme) {
      if (fileUri.scheme != 'http' && fileUri.scheme != 'https') {
        throw const FormatException('Некорректная ссылка на отчёт.');
      }
      return fileUri;
    }

    final reportPath = switch (path) {
      final value when value.startsWith('/uploads/cars-history/') => value,
      final value when value.startsWith('uploads/cars-history/') => '/$value',
      _ => '/uploads/cars-history/${Uri.encodeComponent(path)}',
    };
    return Uri.parse(ApiUrlsConstant.baseApiUrl).resolve(reportPath);
  }

  @override
  Future<GarageActionResponseDto> addCar({required String vin}) async {
    final response = await apiClient.request(
      endpoint: ApiUrlsConstant.profileGarageAdd,
      method: HttpMethodsEnum.post,
      body: {'vin': vin},
      requiresAuth: true,
    );
    return GarageActionResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }

  @override
  Future<GarageActionResponseDto> updateCar({
    required int id,
    required GarageCarUpdateRequestDto request,
  }) async {
    final fields = request.toJson()..removeWhere((_, value) => value == null);
    if (request.media.isNotEmpty) {
      fields['media'] = await Future.wait(
        request.media.map(MultipartFile.fromFile),
      );
    }
    final response = await apiClient.request(
      endpoint: '${ApiUrlsConstant.profileGarage}/$id/update',
      method: HttpMethodsEnum.post,
      body: FormData.fromMap(fields),
      contentType: Headers.multipartFormDataContentType,
      requiresAuth: true,
    );
    return GarageActionResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }

  @override
  Future<GarageActionResponseDto> deleteCar({required int id}) async {
    final response = await apiClient.request(
      endpoint: '${ApiUrlsConstant.profileGarage}/$id/delete',
      method: HttpMethodsEnum.post,
      requiresAuth: true,
    );
    return GarageActionResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }
}
