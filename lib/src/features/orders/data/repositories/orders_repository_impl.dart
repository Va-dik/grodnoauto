import 'dart:developer';

import 'package:flutter/foundation.dart';

import 'package:dio/dio.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/orders/data/datasources/remote/orders_remote_datasource.dart';
import 'package:grodno_sto/src/features/orders/data/dto/add_order_comment_request_dto.dart';
import 'package:grodno_sto/src/features/orders/data/dto/create_modal_order_request_dto.dart';
import 'package:grodno_sto/src/features/orders/data/dto/create_order_request_dto.dart';
import 'package:grodno_sto/src/features/orders/data/dto/order_dto.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/add_order_comment_input.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/create_modal_order_input.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/create_order_input.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/order.dart';
import 'package:grodno_sto/src/features/orders/domain/repositories/orders_repository.dart';

final class OrdersRepositoryImpl implements OrdersRepository {
  OrdersRepositoryImpl({required this.remoteDataSource});

  final OrdersRemoteDataSource remoteDataSource;

  @override
  Future<Result<List<Order>>> getOrders() async {
    try {
      final response = await remoteDataSource.getOrders();
      if (response.success != true || response.data == null) {
        return const Result.failure(message: 'Не удалось загрузить заказы.');
      }
      if (kDebugMode) {
        debugPrint(
          '[ORDERS] list statuses: '
          '${response.data!.tickets.map((t) => '${t.id}:${t.status}').join(', ')}',
        );
      }
      return Result.success(
        data: response.data!.tickets
            .map((ticket) => ticket.toEntity())
            .toList(),
      );
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to load orders',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось загрузить заказы.');
    } catch (error, stackTrace) {
      log('Failed to parse orders', error: error, stackTrace: stackTrace);
      return const Result.failure(message: 'Не удалось обработать заказы.');
    }
  }

  @override
  Future<Result<Order>> getOrder({required int id}) async {
    try {
      final response = await remoteDataSource.getOrder(id: id);
      final ticket = response.data?.ticket;
      if (response.success != true || ticket == null) {
        return const Result.failure(message: 'Не удалось загрузить заказ.');
      }
      return Result.success(data: ticket.toEntity());
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to load order details',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось загрузить заказ.');
    } catch (error, stackTrace) {
      log('Failed to parse order', error: error, stackTrace: stackTrace);
      return const Result.failure(message: 'Не удалось обработать заказ.');
    }
  }

  @override
  Future<Result<Order>> createOrder({required CreateOrderInput input}) async {
    try {
      final response = await remoteDataSource.createOrder(
        request: input.toDto(),
        mediaPaths: input.mediaPaths,
      );
      final ticket = response.ticket;
      if (response.success != true || ticket == null) {
        return const Result.failure(message: 'Не удалось создать заявку.');
      }
      return Result.success(data: ticket.toEntity());
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to create order',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось создать заявку.');
    } catch (error, stackTrace) {
      log(
        'Failed to parse created order',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось обработать ответ.');
    }
  }

  @override
  Future<Result<Order>> createModalOrder({
    required CreateModalOrderInput input,
  }) async {
    try {
      final response = await remoteDataSource.createModalOrder(
        request: input.toDto(),
      );
      final ticket = response.ticket;
      if (response.success != true || ticket == null) {
        return const Result.failure(message: 'Не удалось создать заявку.');
      }
      return Result.success(data: ticket.toEntity());
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to create modal order',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось создать заявку.');
    } catch (error, stackTrace) {
      log(
        'Failed to parse created modal order',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось обработать ответ.');
    }
  }

  @override
  Future<Result<bool>> addComment({required AddOrderCommentInput input}) async {
    try {
      final response = await remoteDataSource.addComment(
        request: input.toDto(),
      );
      if (response.success != true) {
        return const Result.failure(message: 'Не удалось отправить сообщение.');
      }
      return const Result.success(data: true);
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to add order comment',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось отправить сообщение.');
    } catch (error, stackTrace) {
      log(
        'Failed to parse add order comment response',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось обработать ответ.');
    }
  }
}
