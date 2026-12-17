import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/create_modal_order_input.dart';

part 'create_modal_order_request_dto.freezed.dart';
part 'create_modal_order_request_dto.g.dart';

@freezed
sealed class CreateModalOrderRequestDto with _$CreateModalOrderRequestDto {
  const factory CreateModalOrderRequestDto({
    required String title,
    required int typeId,
    @JsonKey(includeIfNull: false) String? phone,
    @JsonKey(name: 'product_id', includeIfNull: false) int? productId,
    @JsonKey(includeIfNull: false) String? message,
  }) = _CreateModalOrderRequestDto;

  factory CreateModalOrderRequestDto.fromJson(Map<String, dynamic> json) =>
      _$CreateModalOrderRequestDtoFromJson(json);
}

extension CreateModalOrderInputMapper on CreateModalOrderInput {
  CreateModalOrderRequestDto toDto() => CreateModalOrderRequestDto(
    title: title,
    typeId: typeId,
    phone: phone,
    productId: productId,
    message: message,
  );
}
