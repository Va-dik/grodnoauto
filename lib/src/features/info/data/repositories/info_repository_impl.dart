import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/info/data/datasources/remote/info_remote_data_source.dart';
import 'package:grodno_sto/src/features/info/data/dto/info_response_dto.dart';
import 'package:grodno_sto/src/features/info/domain/entities/info_item.dart';
import 'package:grodno_sto/src/features/info/domain/repositories/info_repository.dart';

final class InfoRepositoryImpl implements InfoRepository {
  InfoRepositoryImpl({required this.remoteDataSource});

  final InfoRemoteDataSource remoteDataSource;

  @override
  Future<Result<List<InfoItem>>> getInfo() async {
    try {
      final response = await remoteDataSource.getInfo();
      final data = response.data;
      if (!response.success || data == null) {
        return Result.failure(
          message: response.message ?? 'Не удалось загрузить новости и акции.',
        );
      }
      return Result.success(
        data: [
          ...data.discounts.map(
            (item) => item.toEntity(InfoItemType.discount),
          ),
          ...data.news.map((item) => item.toEntity(InfoItemType.blog)),
        ],
      );
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to load news and discounts',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return const Result.failure(
        message: 'Не удалось загрузить новости и акции.',
      );
    } catch (error, stackTrace) {
      log(
        'Failed to parse news and discounts response',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(
        message: 'Не удалось обработать новости и акции.',
      );
    }
  }

  @override
  Future<Result<InfoItem>> getInfoItem({required String slug}) async {
    try {
      final response = await remoteDataSource.getInfoItem(slug: slug);
      final data = response.data;
      if (!response.success || data == null) {
        return Result.failure(
          message: response.message ?? 'Не удалось загрузить материал.',
        );
      }
      final type = switch (data.type) {
        'discount' => InfoItemType.discount,
        'blog' => InfoItemType.blog,
        _ => throw FormatException('Unknown info item type: ${data.type}'),
      };
      return Result.success(
        data: InfoItemDto.fromJson(data.item).toEntity(type),
      );
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to load news or discount',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return Result.failure(
        message: _errorMessage(error.response?.data) ??
            'Не удалось загрузить материал.',
      );
    } catch (error, stackTrace) {
      log(
        'Failed to parse news or discount response',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(
        message: 'Не удалось обработать материал.',
      );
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
