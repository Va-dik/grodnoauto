import 'package:freezed_annotation/freezed_annotation.dart';

part 'order.freezed.dart';

@freezed
sealed class Order with _$Order {
  const factory Order({
    required int id,
    int? number,
    required String name,
    String? phone,
    String? status,
    required int type,
    String? description,
    @Default([]) List<String> media,
    OrderCar? car,
    @Default([]) List<OrderComment> comments,
    String? createdAt,
    @Default(0) int unreadAdminCommentsCount,
    String? lastActivityAt,
  }) = _Order;
}

@freezed
sealed class OrderCar with _$OrderCar {
  const factory OrderCar({
    String? brand,
    String? model,
    int? year,
    String? vin,
  }) = _OrderCar;
}

@freezed
sealed class OrderComment with _$OrderComment {
  const factory OrderComment({
    required int id,
    String? title,
    required String message,
    required String type,
    String? createdAt,
  }) = _OrderComment;
}
