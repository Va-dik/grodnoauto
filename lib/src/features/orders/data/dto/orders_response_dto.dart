import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/features/orders/data/dto/order_dto.dart';

part 'orders_response_dto.freezed.dart';
part 'orders_response_dto.g.dart';

@freezed
sealed class OrdersResponseDto with _$OrdersResponseDto {
  const factory OrdersResponseDto({bool? success, OrdersDataDto? data}) =
      _OrdersResponseDto;

  factory OrdersResponseDto.fromJson(Map<String, dynamic> json) =>
      _$OrdersResponseDtoFromJson(json);
}

@freezed
sealed class OrdersDataDto with _$OrdersDataDto {
  const factory OrdersDataDto({
    @Default([]) List<OrderDto> tickets,
    @JsonKey(name: 'tickets_count') @Default(0) int ticketsCount,
  }) = _OrdersDataDto;

  factory OrdersDataDto.fromJson(Map<String, dynamic> json) =>
      _$OrdersDataDtoFromJson(json);
}

@freezed
sealed class OrderResponseDto with _$OrderResponseDto {
  const factory OrderResponseDto({bool? success, OrderDataDto? data}) =
      _OrderResponseDto;

  factory OrderResponseDto.fromJson(Map<String, dynamic> json) =>
      _$OrderResponseDtoFromJson(json);
}

@freezed
sealed class OrderDataDto with _$OrderDataDto {
  const factory OrderDataDto({
    OrderDto? ticket,
    @JsonKey(name: 'tickets_count') @Default(0) int ticketsCount,
  }) = _OrderDataDto;

  factory OrderDataDto.fromJson(Map<String, dynamic> json) =>
      _$OrderDataDtoFromJson(json);
}

@freezed
sealed class CreateOrderResponseDto with _$CreateOrderResponseDto {
  const factory CreateOrderResponseDto({bool? success, OrderDto? ticket}) =
      _CreateOrderResponseDto;

  factory CreateOrderResponseDto.fromJson(Map<String, dynamic> json) =>
      _$CreateOrderResponseDtoFromJson(json);
}

@freezed
sealed class TicketActionResponseDto with _$TicketActionResponseDto {
  const factory TicketActionResponseDto({bool? success}) =
      _TicketActionResponseDto;

  factory TicketActionResponseDto.fromJson(Map<String, dynamic> json) =>
      _$TicketActionResponseDtoFromJson(json);
}
