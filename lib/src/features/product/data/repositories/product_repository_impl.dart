import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/product/data/datasources/remote/product_remote_data_source.dart';
import 'package:grodno_sto/src/features/product/data/datasources/remote/usd_exchange_rate_remote_data_source.dart';
import 'package:grodno_sto/src/features/product/data/dto/product_details_response_dto.dart';
import 'package:grodno_sto/src/features/product/domain/entities/product_details.dart';
import 'package:grodno_sto/src/features/product/domain/repositories/product_repository.dart';

final class ProductRepositoryImpl implements ProductRepository {
  ProductRepositoryImpl({
    required this._remoteDataSource,
    required this._usdExchangeRateDataSource,
  });

  final ProductRemoteDataSource _remoteDataSource;
  final UsdExchangeRateRemoteDataSource _usdExchangeRateDataSource;

  @override
  Future<Result<ProductDetails>> getProductBySlug(String slug) async {
    try {
      final result = await _remoteDataSource.getProductBySlug(slug);
      final response = result.dto;
      final product = response.data?.product;
      if (response.success != true || product == null) {
        return const Result.failure(message: 'Не удалось загрузить товар.');
      }
      return Result.success(
        data: product.toEntity().copyWith(
          testDriveAvailable: result.testDriveAvailable,
        ),
      );
    } on DioException catch (error, stackTrace) {
      // Тело ответа целиком не логируем: там могут быть персональные
      // данные. Достаточно статуса и сообщения.
      log(
        'Failed to load product details '
        '(status: ${error.response?.statusCode})',
        error: error.message,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось загрузить товар.');
    } catch (error, stackTrace) {
      log(
        'Failed to parse product details',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось обработать товар.');
    }
  }

  @override
  Future<Result<double>> getUsdExchangeRate() async {
    try {
      return Result.success(
        data: await _usdExchangeRateDataSource.getUsdExchangeRate(),
      );
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to load NBRB USD exchange rate '
        '(status: ${error.response?.statusCode})',
        error: error.message,
        stackTrace: stackTrace,
      );
      return const Result.failure(
        message: 'Не удалось загрузить курс доллара.',
      );
    } catch (error, stackTrace) {
      log(
        'Failed to parse NBRB USD exchange rate',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(
        message: 'Не удалось обработать курс доллара.',
      );
    }
  }
}
