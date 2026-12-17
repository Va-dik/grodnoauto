import 'package:freezed_annotation/freezed_annotation.dart';

part 'add_order_comment_input.freezed.dart';

@freezed
sealed class AddOrderCommentInput with _$AddOrderCommentInput {
  const factory AddOrderCommentInput({
    required int ticketId,
    required String message,
  }) = _AddOrderCommentInput;
}
