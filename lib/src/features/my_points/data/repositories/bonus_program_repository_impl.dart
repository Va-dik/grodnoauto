import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/my_points/data/datasources/remote/bonus_program_remote_data_source.dart';
import 'package:grodno_sto/src/features/my_points/domain/repositories/bonus_program_repository.dart';

final class BonusProgramRepositoryImpl implements BonusProgramRepository {
  BonusProgramRepositoryImpl({required this.remoteDataSource});

  final BonusProgramRemoteDataSource remoteDataSource;

  @override
  Future<Result<String>> getBonusProgramText() async {
    try {
      final response = await remoteDataSource.getBonusProgramText();
      final data = response.data;
      if (!response.success || data == null || data.text.isEmpty) {
        return Result.failure(
          message: response.message ?? 'Не удалось загрузить бонусную программу.',
        );
      }
      return Result.success(data: data.text);
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to load bonus program text',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return const Result.failure(
        message: 'Не удалось загрузить бонусную программу.',
      );
    } catch (error, stackTrace) {
      log(
        'Failed to parse bonus program response',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(
        message: 'Не удалось обработать бонусную программу.',
      );
    }
  }
}
