import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/api_client/enum/http_method_enum.dart';
import 'package:grodno_sto/src/features/notifications/data/dto/notification_dto.dart';

abstract interface class NotificationRemoteDataSource {
  Future<NotificationListResponseDto> getNotifications({
    required int page,
    required int perPage,
  });

  Future<NotificationResponseDto> getNotification({required int id});

  Future<NotificationResponseDto> markNotificationRead({required int id});

  Future<NotificationActionResponseDto> markAllNotificationsRead();

  Future<NotificationActionResponseDto> deleteNotification({required int id});

  Future<NotificationActionResponseDto> deleteAllNotifications();
}

final class NotificationRemoteDataSourceImpl
    implements NotificationRemoteDataSource {
  NotificationRemoteDataSourceImpl({required this.apiClient});

  final ApiClient apiClient;

  @override
  Future<NotificationListResponseDto> getNotifications({
    required int page,
    required int perPage,
  }) async {
    final response = await apiClient.request(
      endpoint: ApiUrlsConstant.notifications,
      method: HttpMethodsEnum.get,
      queryParameters: {'page': page, 'per_page': perPage},
      requiresAuth: true,
    );
    return NotificationListResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }

  @override
  Future<NotificationResponseDto> getNotification({required int id}) async {
    final response = await apiClient.request(
      endpoint: '${ApiUrlsConstant.notifications}/$id',
      method: HttpMethodsEnum.get,
      requiresAuth: true,
    );
    return NotificationResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }

  @override
  Future<NotificationResponseDto> markNotificationRead({
    required int id,
  }) async {
    final response = await apiClient.request(
      endpoint: '${ApiUrlsConstant.notifications}/$id/read',
      method: HttpMethodsEnum.post,
      requiresAuth: true,
    );
    return NotificationResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }

  @override
  Future<NotificationActionResponseDto> markAllNotificationsRead() async {
    final response = await apiClient.request(
      endpoint: ApiUrlsConstant.notificationsReadAll,
      method: HttpMethodsEnum.post,
      requiresAuth: true,
    );
    return NotificationActionResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }

  @override
  Future<NotificationActionResponseDto> deleteNotification({
    required int id,
  }) async {
    final response = await apiClient.request(
      endpoint: '${ApiUrlsConstant.notifications}/$id',
      method: HttpMethodsEnum.delete,
      requiresAuth: true,
    );
    return NotificationActionResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }

  @override
  Future<NotificationActionResponseDto> deleteAllNotifications() async {
    final response = await apiClient.request(
      endpoint: ApiUrlsConstant.notifications,
      method: HttpMethodsEnum.delete,
      requiresAuth: true,
    );
    return NotificationActionResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }
}
