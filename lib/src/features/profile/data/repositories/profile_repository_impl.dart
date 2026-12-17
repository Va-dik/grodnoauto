import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/profile/data/datasources/remote/profile_remote_data_source.dart';
import 'package:grodno_sto/src/features/profile/data/dto/change_profile_request_dto.dart';
import 'package:grodno_sto/src/features/profile/data/dto/profile_dto.dart';
import 'package:grodno_sto/src/features/profile/data/dto/update_consent_request_dto.dart';
import 'package:grodno_sto/src/features/profile/domain/entities/profile.dart';
import 'package:grodno_sto/src/features/profile/domain/entities/profile_change_input.dart';
import 'package:grodno_sto/src/features/profile/domain/entities/profile_consent.dart';
import 'package:grodno_sto/src/features/profile/domain/repositories/profile_repository.dart';

final class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl({required this.remoteDataSource});

  final ProfileRemoteDataSource remoteDataSource;

  @override
  Future<Result<({Profile profile, ProfileCounts counts})>> getProfile() async {
    try {
      final response = await remoteDataSource.getProfile();
      final user = response.data?.user;
      if (response.success != true || user == null) {
        return const Result.failure(message: 'Не удалось загрузить профиль.');
      }
      return Result.success(
        data: (
          profile: user.toEntity(),
          counts: response.data?.counts?.toEntity() ?? const ProfileCounts(),
        ),
      );
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to load profile',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось загрузить профиль.');
    } catch (error, stackTrace) {
      log('Failed to parse profile', error: error, stackTrace: stackTrace);
      return const Result.failure(message: 'Не удалось обработать профиль.');
    }
  }

  @override
  Future<Result<bool>> updateConsent({
    required ProfileConsent consent,
    required bool value,
  }) async {
    try {
      final response = await remoteDataSource.updateConsent(
        request: consent.toDto(value),
      );
      if (response.success != true) {
        return Result.failure(
          message: response.message ?? 'Не удалось сохранить согласие.',
        );
      }
      return const Result.success(data: true);
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to update profile consent',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось сохранить согласие.');
    } catch (error, stackTrace) {
      log('Failed to update consent', error: error, stackTrace: stackTrace);
      return const Result.failure(message: 'Не удалось сохранить согласие.');
    }
  }

  @override
  Future<Result<String>> uploadAvatar({required String filePath}) async {
    try {
      final response = await remoteDataSource.uploadAvatar(filePath: filePath);
      final url = response.data?.url;
      if (response.success != true || url == null || url.isEmpty) {
        return Result.failure(
          message: response.message ?? 'Не удалось загрузить фотографию.',
        );
      }
      return Result.success(data: url);
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to upload profile avatar',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось загрузить фотографию.');
    } catch (error, stackTrace) {
      log(
        'Failed to parse avatar response',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось загрузить фотографию.');
    }
  }

  @override
  Future<Result<String>> changeProfile({
    required ProfileChangeInput input,
  }) async {
    try {
      final response = await remoteDataSource.changeProfile(
        request: input.toDto(),
      );
      if (response.success != true) {
        return Result.failure(
          message: response.message ?? 'Не удалось изменить профиль.',
        );
      }
      return Result.success(
        data: response.message ?? 'Данные профиля обновлены.',
      );
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to change profile',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось изменить профиль.');
    } catch (error, stackTrace) {
      log('Failed to change profile', error: error, stackTrace: stackTrace);
      return const Result.failure(message: 'Не удалось изменить профиль.');
    }
  }

  @override
  Future<Result<String>> requestPhoneChange({required String phone}) async {
    try {
      final response = await remoteDataSource.requestPhoneChange(phone: phone);
      if (response.success != true) {
        return Result.failure(
          message: response.message ?? 'Не удалось отправить SMS-код.',
        );
      }
      return Result.success(
        data: response.message ?? 'Код подтверждения отправлен.',
      );
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to request phone change',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось отправить SMS-код.');
    } catch (error, stackTrace) {
      log(
        'Failed to request phone change',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось отправить SMS-код.');
    }
  }

  @override
  Future<Result<String>> verifyPhoneChange({required String code}) async {
    try {
      final response = await remoteDataSource.verifyPhoneChange(code: code);
      if (response.success != true) {
        return Result.failure(
          message: response.message ?? 'Не удалось подтвердить номер.',
        );
      }
      return Result.success(
        data: response.message ?? 'Номер телефона успешно изменён.',
      );
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to verify phone change',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось подтвердить номер.');
    } catch (error, stackTrace) {
      log(
        'Failed to verify phone change',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(message: 'Не удалось подтвердить номер.');
    }
  }

  @override
  Future<Result<String>> resendPhoneChangeCode() async {
    try {
      final response = await remoteDataSource.resendPhoneChangeCode();
      if (response.success != true) {
        return Result.failure(
          message: response.message ?? 'Не удалось отправить код повторно.',
        );
      }
      return Result.success(data: response.message ?? 'Новый код отправлен.');
    } on DioException catch (error, stackTrace) {
      log(
        'Failed to resend phone change code',
        error: error.response?.data ?? error,
        stackTrace: stackTrace,
      );
      return const Result.failure(
        message: 'Не удалось отправить код повторно.',
      );
    } catch (error, stackTrace) {
      log(
        'Failed to resend phone change code',
        error: error,
        stackTrace: stackTrace,
      );
      return const Result.failure(
        message: 'Не удалось отправить код повторно.',
      );
    }
  }
}
