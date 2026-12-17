import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/create_order_input.dart';

part 'create_order_request_dto.freezed.dart';
part 'create_order_request_dto.g.dart';

@freezed
sealed class CreateOrderRequestDto with _$CreateOrderRequestDto {
  const factory CreateOrderRequestDto({
    required int type,
    @JsonKey(includeIfNull: false) int? shopId,
    @JsonKey(includeIfNull: false) int? carId,
    @JsonKey(includeIfNull: false) String? name,
    @JsonKey(includeIfNull: false) String? phone,
    @JsonKey(includeIfNull: false) String? description,
  }) = _CreateOrderRequestDto;

  factory CreateOrderRequestDto.fromJson(Map<String, dynamic> json) =>
      _$CreateOrderRequestDtoFromJson(json);
}

extension CreateOrderInputMapper on CreateOrderInput {
  CreateOrderRequestDto toDto() => CreateOrderRequestDto(
    type: type,
    shopId: shopId,
    carId: carId,
    name: name,
    phone: phone,
    description: description,
  );
}
