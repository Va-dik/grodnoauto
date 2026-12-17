import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_modal_order_input.freezed.dart';

@freezed
sealed class CreateModalOrderInput with _$CreateModalOrderInput {
  const factory CreateModalOrderInput({
    required String title,
    required int typeId,
    String? phone,
    int? productId,
    String? message,
  }) = _CreateModalOrderInput;
}
