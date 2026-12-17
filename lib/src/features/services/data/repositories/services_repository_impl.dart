import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/core/data/models/service_center/service_center_model.dart';
import 'package:grodno_sto/src/features/services/data/datasources/remote/services_remote_data_source.dart';
import 'package:grodno_sto/src/features/services/data/dto/services_response_dto.dart';
import 'package:grodno_sto/src/features/services/domain/repositories/services_repository.dart';

final class ServicesRepositoryImpl implements ServicesRepository {
  ServicesRepositoryImpl({required this.remoteDataSource});

  final ServicesRemoteDataSource remoteDataSource;

  @override
  Future<Result<List<ServiceCenterModel>>> getServices() async {
    try {
      final response = await remoteDataSource.getServices();
      if (!response.success || response.data == null) {
        return Result.failure(
          message: response.message ?? 'Не удалось загрузить список сервисов.',
        );
      }

      return Result.success(
        data: response.data!.shops
            .map((shop) => shop.toEntity())
            .toList(growable: false),
      );
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to load service centers',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return const Result.failure(
        message: 'Не удалось загрузить список сервисов.',
      );
    } catch (error, stackTrace) {
      log(
        'Failed to parse service centers response',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(
        message: 'Не удалось обработать список сервисов.',
      );
    }
  }
}
