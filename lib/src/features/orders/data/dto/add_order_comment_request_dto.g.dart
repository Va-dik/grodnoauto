// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_order_comment_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AddOrderCommentRequestDto _$AddOrderCommentRequestDtoFromJson(
  Map<String, dynamic> json,
) => _AddOrderCommentRequestDto(
  ticketId: (json['ticketId'] as num).toInt(),
  message: json['message'] as String,
);

Map<String, dynamic> _$AddOrderCommentRequestDtoToJson(
  _AddOrderCommentRequestDto instance,
) => <String, dynamic>{
  'ticketId': instance.ticketId,
  'message': instance.message,
};
