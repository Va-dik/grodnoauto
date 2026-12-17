import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/notifications/data/datasources/remote/notification_remote_data_source.dart';
import 'package:grodno_sto/src/features/notifications/data/dto/notification_dto.dart';
import 'package:grodno_sto/src/features/notifications/domain/entities/notification.dart';
import 'package:grodno_sto/src/features/notifications/domain/entities/notification_page.dart';
import 'package:grodno_sto/src/features/notifications/domain/repositories/notification_repository.dart';

final class NotificationRepositoryImpl implements NotificationRepository {
  NotificationRepositoryImpl({required this.remoteDataSource});

  final NotificationRemoteDataSource remoteDataSource;

  @override
  Future<Result<NotificationPage>> getNotifications({
    required int page,
    required int perPage,
  }) async {
    try {
      final response = await remoteDataSource.getNotifications(
        page: page,
        perPage: perPage,
      );
      if (response.status != 'success') {
        return const Result.failure(
          message: 'Не удалось загрузить уведомления.',
        );
      }
      return Result.success(
        data: NotificationPage(
          notifications: response.data.map((item) => item.toEntity()).toList(),
          currentPage: response.meta?.currentPage ?? page,
          lastPage: response.meta?.lastPage ?? page,
          unreadCount: response.unreadCount,
        ),
      );
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to load notifications',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось загрузить уведомления.');
    } catch (error, stackTrace) {
      log(
        'Failed to parse notifications',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(
        message: 'Не удалось обработать уведомления.',
      );
    }
  }

  @override
  Future<Result<Notification>> getNotification({required int id}) async {
    try {
      final response = await remoteDataSource.getNotification(id: id);
      if (response.status != 'success' || response.data == null) {
        return const Result.failure(message: 'Не удалось открыть уведомление.');
      }
      return Result.success(data: response.data!.toEntity());
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to load notification details',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось открыть уведомление.');
    } catch (error, stackTrace) {
      log(
        'Failed to parse notification details',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(
        message: 'Не удалось обработать уведомление.',
      );
    }
  }

  @override
  Future<Result<bool>> markNotificationRead({required int id}) async {
    try {
      final response = await remoteDataSource.markNotificationRead(id: id);
      if (response.status != 'success') {
        return const Result.failure(
          message: 'Не удалось отметить уведомление прочитанным.',
        );
      }
      return const Result.success(data: true);
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to mark notification read',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return const Result.failure(
        message: 'Не удалось отметить уведомление прочитанным.',
      );
    } catch (error, stackTrace) {
      log(
        'Failed to mark notification read',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(
        message: 'Не удалось отметить уведомление прочитанным.',
      );
    }
  }

  @override
  Future<Result<bool>> markAllNotificationsRead() async {
    try {
      final response = await remoteDataSource.markAllNotificationsRead();
      if (response.status != 'success') {
        return const Result.failure(
          message: 'Не удалось отметить уведомления прочитанными.',
        );
      }
      return const Result.success(data: true);
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to mark all notifications read',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return const Result.failure(
        message: 'Не удалось отметить уведомления прочитанными.',
      );
    } catch (error, stackTrace) {
      log(
        'Failed to mark all notifications read',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(
        message: 'Не удалось отметить уведомления прочитанными.',
      );
    }
  }

  @override
  Future<Result<bool>> deleteNotification({required int id}) async {
    try {
      final response = await remoteDataSource.deleteNotification(id: id);
      if (response.status != 'success') {
        return const Result.failure(message: 'Не удалось удалить уведомление.');
      }
      return const Result.success(data: true);
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to delete notification',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось удалить уведомление.');
    } catch (error, stackTrace) {
      log(
        'Failed to delete notification',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось удалить уведомление.');
    }
  }

  @override
  Future<Result<bool>> deleteAllNotifications() async {
    try {
      final response = await remoteDataSource.deleteAllNotifications();
      if (response.status != 'success') {
        return const Result.failure(message: 'Не удалось удалить уведомления.');
      }
      return const Result.success(data: true);
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to clear notifications',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось удалить уведомления.');
    } catch (error, stackTrace) {
      log(
        'Failed to clear notifications',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось удалить уведомления.');
    }
  }
}
