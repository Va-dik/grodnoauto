import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/add_order_comment_input.dart';

part 'add_order_comment_request_dto.freezed.dart';
part 'add_order_comment_request_dto.g.dart';

@freezed
sealed class AddOrderCommentRequestDto with _$AddOrderCommentRequestDto {
  const factory AddOrderCommentRequestDto({
    required int ticketId,
    required String message,
  }) = _AddOrderCommentRequestDto;

  factory AddOrderCommentRequestDto.fromJson(Map<String, dynamic> json) =>
      _$AddOrderCommentRequestDtoFromJson(json);
}

extension AddOrderCommentInputMapper on AddOrderCommentInput {
  AddOrderCommentRequestDto toDto() =>
      AddOrderCommentRequestDto(ticketId: ticketId, message: message);
}
