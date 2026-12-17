// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_modal_order_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateModalOrderRequestDto _$CreateModalOrderRequestDtoFromJson(
  Map<String, dynamic> json,
) => _CreateModalOrderRequestDto(
  title: json['title'] as String,
  typeId: (json['typeId'] as num).toInt(),
  phone: json['phone'] as String?,
  productId: (json['product_id'] as num?)?.toInt(),
  message: json['message'] as String?,
);

Map<String, dynamic> _$CreateModalOrderRequestDtoToJson(
  _CreateModalOrderRequestDto instance,
) => <String, dynamic>{
  'title': instance.title,
  'typeId': instance.typeId,
  'phone': ?instance.phone,
  'product_id': ?instance.productId,
  'message': ?instance.message,
};
