import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/garage/data/datasources/remote/garage_remote_data_source.dart';
import 'package:grodno_sto/src/features/garage/data/dto/garage_car_dto.dart';
import 'package:grodno_sto/src/features/garage/data/dto/garage_car_update_request_dto.dart';
import 'package:grodno_sto/src/features/garage/domain/entities/garage_car.dart';
import 'package:grodno_sto/src/features/garage/domain/entities/garage_car_update_input.dart';
import 'package:grodno_sto/src/features/garage/domain/entities/service_history_entry.dart';
import 'package:grodno_sto/src/features/garage/domain/repositories/garage_repository.dart';

final class GarageRepositoryImpl implements GarageRepository {
  GarageRepositoryImpl({required this.remoteDataSource});

  final GarageRemoteDataSource remoteDataSource;

  @override
  Future<Result<List<GarageCar>>> getGarage() async {
    try {
      final response = await remoteDataSource.getGarage();
      if (!response.success || response.data == null) {
        return Result.failure(
          message: response.message ?? 'Не удалось загрузить гараж.',
        );
      }
      return Result.success(
        data: response.data!.autos.map((auto) => auto.toEntity()).toList(),
      );
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to load garage',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось загрузить гараж.');
    } catch (error, stackTrace) {
      log(
        'Failed to parse garage response',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось обработать гараж.');
    }
  }

  @override
  Future<Result<GarageCar>> getCar({required int id}) async {
    try {
      final response = await remoteDataSource.getCar(id: id);
      final auto = response.data?.auto;
      if (!response.success || auto == null) {
        return Result.failure(
          message: response.message ?? 'Не удалось загрузить автомобиль.',
        );
      }
      return Result.success(data: auto.toEntity());
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to load garage car',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось загрузить автомобиль.');
    } catch (error, stackTrace) {
      log(
        'Failed to parse garage car response',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(
        message: 'Не удалось обработать данные автомобиля.',
      );
    }
  }

  @override
  Future<Result<List<ServiceHistoryEntry>>> getServiceHistory({
    required String vin,
  }) async {
    try {
      final entries = await remoteDataSource.getServiceHistory(vin: vin);
      return Result.success(
        data: entries.map((entry) => entry.toEntity()).toList(),
      );
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to load car service history',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return const Result.failure(
        message: 'Не удалось загрузить историю посещений.',
      );
    } catch (error, stackTrace) {
      log(
        'Failed to parse car service history',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(
        message: 'Не удалось обработать историю посещений.',
      );
    }
  }

  @override
  Future<Result<bool>> downloadServiceHistoryReport({
    required String file,
    required void Function(int received, int total) onProgress,
  }) async {
    try {
      await remoteDataSource.downloadServiceHistoryReport(
        file: file,
        onProgress: onProgress,
      );
      return const Result.success(data: true);
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to download car service report',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось скачать отчёт.');
    } catch (error, stackTrace) {
      log(
        'Failed to save car service report',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось сохранить отчёт.');
    }
  }

  @override
  Future<Result<bool>> addCar({required String vin}) =>
      _runAction('add garage car', () => remoteDataSource.addCar(vin: vin));

  @override
  Future<Result<bool>> updateCar({required GarageCarUpdateInput input}) =>
      _runAction(
        'update garage car',
        () => remoteDataSource.updateCar(id: input.id, request: input.toDto()),
      );

  @override
  Future<Result<bool>> deleteCar({required int id}) =>
      _runAction('delete garage car', () => remoteDataSource.deleteCar(id: id));

  Future<Result<bool>> _runAction(
    String action,
    Future<GarageActionResponseDto> Function() request,
  ) async {
    try {
      final response = await request();
      if (!response.success) {
        return Result.failure(
          message:
              response.message ?? response.error ?? 'Операция не выполнена.',
        );
      }
      return const Result.success(data: true);
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to $action',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return Result.failure(
        message:
            _errorMessage(error.response?.data) ??
            'Не удалось выполнить операцию.',
      );
    } catch (error, stackTrace) {
      log('Failed to $action', error: error, stackTrace: stackTrace);
      return const Result.failure(message: 'Не удалось выполнить операцию.');
    }
  }

  String? _errorMessage(Object? data) {
    if (data is Map<String, dynamic>) {
      final message = data['message'] ?? data['error'];
      return message is String ? message : null;
    }
    return null;
  }
}
