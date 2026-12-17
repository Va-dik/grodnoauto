import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_order_input.freezed.dart';

@freezed
sealed class CreateOrderInput with _$CreateOrderInput {
  const factory CreateOrderInput({
    required int type,
    int? shopId,
    int? carId,
    String? name,
    String? phone,
    String? description,
    @Default([]) List<String> mediaPaths,
  }) = _CreateOrderInput;
}
