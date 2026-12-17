import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/site_pages/data/datasources/remote/site_pages_remote_data_source.dart';
import 'package:grodno_sto/src/features/site_pages/domain/entities/site_page.dart';
import 'package:grodno_sto/src/features/site_pages/domain/repositories/site_pages_repository.dart';

final class SitePagesRepositoryImpl implements SitePagesRepository {
  SitePagesRepositoryImpl({required this.remoteDataSource});

  final SitePagesRemoteDataSource remoteDataSource;

  @override
  Future<Result<List<SitePageSummary>>> getPages() async {
    try {
      final response = await remoteDataSource.getPages();
      if (!response.success) {
        return Result.failure(
          message: response.message ?? 'Не удалось загрузить страницы.',
        );
      }
      return Result.success(
        data: response.pages.map((page) => page.toEntity()).toList(),
      );
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to load site pages',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return Result.failure(
        message:
            _errorMessage(error.response?.data) ??
            'Не удалось загрузить страницы.',
      );
    } catch (error, stackTrace) {
      log(
        'Failed to parse site pages response',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(
        message: 'Не удалось обработать список страниц.',
      );
    }
  }

  @override
  Future<Result<SitePage>> getPage({required String slug}) async {
    try {
      final response = await remoteDataSource.getPage(slug: slug);
      final page = response.page;
      if (!response.success || page == null) {
        return Result.failure(
          message: response.message ?? 'Не удалось загрузить страницу.',
        );
      }
      return Result.success(data: page.toEntity());
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to load site page',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return Result.failure(
        message: error.response?.statusCode == 404
            ? 'Страница не найдена.'
            : _errorMessage(error.response?.data) ??
                  'Не удалось загрузить страницу.',
      );
    } catch (error, stackTrace) {
      log(
        'Failed to parse site page response',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось обработать страницу.');
    }
  }

  String? _errorMessage(Object? data) {
    if (data is Map<String, dynamic>) {
      final message = data['message'] ?? data['error'];
      if (message is String) return message;
    }
    return null;
  }
}
