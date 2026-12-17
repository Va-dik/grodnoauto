import 'package:dio/dio.dart';
import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/api_client/enum/http_method_enum.dart';
import 'package:grodno_sto/src/features/orders/data/dto/add_order_comment_request_dto.dart';
import 'package:grodno_sto/src/features/orders/data/dto/create_modal_order_request_dto.dart';
import 'package:grodno_sto/src/features/orders/data/dto/create_order_request_dto.dart';
import 'package:grodno_sto/src/features/orders/data/dto/orders_response_dto.dart';

abstract interface class OrdersRemoteDataSource {
  Future<OrdersResponseDto> getOrders();

  Future<OrderResponseDto> getOrder({required int id});

  Future<CreateOrderResponseDto> createOrder({
    required CreateOrderRequestDto request,
    List<String> mediaPaths = const [],
  });

  Future<CreateOrderResponseDto> createModalOrder({
    required CreateModalOrderRequestDto request,
  });

  Future<TicketActionResponseDto> addComment({
    required AddOrderCommentRequestDto request,
  });
}

final class OrdersRemoteDataSourceImpl implements OrdersRemoteDataSource {
  OrdersRemoteDataSourceImpl({required this.apiClient});

  final ApiClient apiClient;

  @override
  Future<OrdersResponseDto> getOrders() async {
    final response = await apiClient.request(
      endpoint: ApiUrlsConstant.profileRequests,
      method: HttpMethodsEnum.get,
      requiresAuth: true,
    );
    return OrdersResponseDto.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<OrderResponseDto> getOrder({required int id}) async {
    final response = await apiClient.request(
      endpoint: '${ApiUrlsConstant.profileRequests}/$id',
      method: HttpMethodsEnum.get,
      requiresAuth: true,
    );
    return OrderResponseDto.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<CreateOrderResponseDto> createOrder({
    required CreateOrderRequestDto request,
    List<String> mediaPaths = const [],
  }) async {
    Object body = request.toJson()..removeWhere((_, value) => value == null);
    String? contentType;
    if (mediaPaths.isNotEmpty) {
      final fields = Map<String, dynamic>.from(body as Map<String, dynamic>);
      fields['media[]'] = await Future.wait(
        mediaPaths.map(
          (path) => MultipartFile.fromFile(
            path,
            filename: path.split(RegExp(r'[\\/]')).last,
          ),
        ),
      );
      body = FormData.fromMap(fields);
      contentType = Headers.multipartFormDataContentType;
    }
    final response = await apiClient.request(
      endpoint: ApiUrlsConstant.tickets,
      method: HttpMethodsEnum.post,
      body: body,
      contentType: contentType,
      requiresAuth: true,
    );
    return CreateOrderResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }

  @override
  Future<CreateOrderResponseDto> createModalOrder({
    required CreateModalOrderRequestDto request,
  }) async {
    final response = await apiClient.request(
      endpoint: ApiUrlsConstant.ticketAddModal,
      method: HttpMethodsEnum.post,
      body: request.toJson(),
      requiresAuth: true,
    );
    return CreateOrderResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }

  @override
  Future<TicketActionResponseDto> addComment({
    required AddOrderCommentRequestDto request,
  }) async {
    final response = await apiClient.request(
      endpoint: ApiUrlsConstant.ticketUpdate,
      method: HttpMethodsEnum.post,
      body: request.toJson(),
      requiresAuth: true,
    );
    return TicketActionResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }
}
