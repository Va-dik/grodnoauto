import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/site_settings/data/datasources/remote/site_settings_remote_data_source.dart';
import 'package:grodno_sto/src/features/site_settings/data/dto/site_settings_response_dto.dart';
import 'package:grodno_sto/src/features/site_settings/domain/entities/site_settings.dart';
import 'package:grodno_sto/src/features/site_settings/domain/repositories/site_settings_repository.dart';

final class SiteSettingsRepositoryImpl implements SiteSettingsRepository {
  SiteSettingsRepositoryImpl({required this.remoteDataSource});

  final SiteSettingsRemoteDataSource remoteDataSource;

  @override
  Future<Result<SiteSettings>> getSettings() async {
    try {
      final response = await remoteDataSource.getSettings();
      final settings = response.data?.settings;
      if (!response.success || settings == null) {
        return Result.failure(
          message: response.message ?? 'Не удалось загрузить настройки сайта.',
        );
      }
      return Result.success(data: settings.toEntity());
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to load site settings',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return const Result.failure(
        message: 'Не удалось загрузить настройки сайта.',
      );
    } catch (error, stackTrace) {
      log(
        'Failed to parse site settings response',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(
        message: 'Не удалось обработать настройки сайта.',
      );
    }
  }
}
