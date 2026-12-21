// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'orders_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrdersResponseDto _$OrdersResponseDtoFromJson(Map<String, dynamic> json) =>
    _OrdersResponseDto(
      success: json['success'] as bool?,
      data: json['data'] == null
          ? null
          : OrdersDataDto.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OrdersResponseDtoToJson(_OrdersResponseDto instance) =>
    <String, dynamic>{'success': instance.success, 'data': instance.data};

_OrdersDataDto _$OrdersDataDtoFromJson(Map<String, dynamic> json) =>
    _OrdersDataDto(
      tickets:
          (json['tickets'] as List<dynamic>?)
              ?.map((e) => OrderDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      ticketsCount: (json['tickets_count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$OrdersDataDtoToJson(_OrdersDataDto instance) =>
    <String, dynamic>{
      'tickets': instance.tickets,
      'tickets_count': instance.ticketsCount,
    };

_OrderResponseDto _$OrderResponseDtoFromJson(Map<String, dynamic> json) =>
    _OrderResponseDto(
      success: json['success'] as bool?,
      data: json['data'] == null
          ? null
          : OrderDataDto.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OrderResponseDtoToJson(_OrderResponseDto instance) =>
    <String, dynamic>{'success': instance.success, 'data': instance.data};

_OrderDataDto _$OrderDataDtoFromJson(Map<String, dynamic> json) =>
    _OrderDataDto(
      ticket: json['ticket'] == null
          ? null
          : OrderDto.fromJson(json['ticket'] as Map<String, dynamic>),
      ticketsCount: (json['tickets_count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$OrderDataDtoToJson(_OrderDataDto instance) =>
    <String, dynamic>{
      'ticket': instance.ticket,
      'tickets_count': instance.ticketsCount,
    };

_CreateOrderResponseDto _$CreateOrderResponseDtoFromJson(
  Map<String, dynamic> json,
) => _CreateOrderResponseDto(
  success: json['success'] as bool?,
  ticket: json['ticket'] == null
      ? null
      : OrderDto.fromJson(json['ticket'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CreateOrderResponseDtoToJson(
  _CreateOrderResponseDto instance,
) => <String, dynamic>{'success': instance.success, 'ticket': instance.ticket};

_TicketActionResponseDto _$TicketActionResponseDtoFromJson(
  Map<String, dynamic> json,
) => _TicketActionResponseDto(success: json['success'] as bool?);

Map<String, dynamic> _$TicketActionResponseDtoToJson(
  _TicketActionResponseDto instance,
) => <String, dynamic>{'success': instance.success};
