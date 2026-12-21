import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/order.dart';

part 'order_dto.freezed.dart';
part 'order_dto.g.dart';

List<String> _mediaFromJson(Object? json) {
  Iterable<dynamic> values;

  if (json is List<dynamic>) {
    values = json;
  } else if (json is Map<dynamic, dynamic>) {
    values = json.values;
  } else {
    return const [];
  }

  return values
      .map((value) {
        if (value is String) return value;
        if (value is Map<dynamic, dynamic>) {
          for (final key in [
            'url',
            'original_url',
            'full_url',
            'path',
            'file_path',
            'storage_path',
            'media',
            'file',
          ]) {
            final candidate = value[key];
            if (candidate is String && candidate.isNotEmpty) return candidate;
          }
        }
        return null;
      })
      .whereType<String>()
      .toList();
}

List<OrderCommentDto> _commentsFromJson(Object? json) => switch (json) {
  List<dynamic> comments =>
    comments
        .whereType<Map<String, dynamic>>()
        .map(OrderCommentDto.fromJson)
        .toList(),
  _ => const [],
};

@freezed
sealed class OrderDto with _$OrderDto {
  const factory OrderDto({
    required int id,
    int? number,
    @Default('') String name,
    String? phone,
    String? status,
    @Default(0) int type,
    String? description,
    @JsonKey(fromJson: _mediaFromJson) @Default([]) List<String> media,
    OrderCarDto? car,
    @JsonKey(fromJson: _commentsFromJson)
    @Default([])
    List<OrderCommentDto> comments,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'unread_admin_comments_count')
    @Default(0)
    int unreadAdminCommentsCount,
    @JsonKey(name: 'last_activity_at') String? lastActivityAt,
  }) = _OrderDto;

  factory OrderDto.fromJson(Map<String, dynamic> json) =>
      _$OrderDtoFromJson(json);
}

@freezed
sealed class OrderCarDto with _$OrderCarDto {
  const factory OrderCarDto({
    String? brand,
    String? model,
    int? year,
    String? vin,
  }) = _OrderCarDto;

  factory OrderCarDto.fromJson(Map<String, dynamic> json) =>
      _$OrderCarDtoFromJson(json);
}

@freezed
sealed class OrderCommentDto with _$OrderCommentDto {
  const factory OrderCommentDto({
    required int id,
    String? title,
    @Default('') String message,
    @Default('') String type,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _OrderCommentDto;

  factory OrderCommentDto.fromJson(Map<String, dynamic> json) =>
      _$OrderCommentDtoFromJson(json);
}

extension OrderDtoMapper on OrderDto {
  Order toEntity() => Order(
    id: id,
    number: number,
    name: name,
    phone: phone,
    status: status,
    type: type,
    description: description,
    media: media,
    car: car?.toEntity(),
    comments: comments.map((comment) => comment.toEntity()).toList(),
    createdAt: createdAt,
    unreadAdminCommentsCount: unreadAdminCommentsCount,
    lastActivityAt: lastActivityAt,
  );
}

extension OrderCarDtoMapper on OrderCarDto {
  OrderCar toEntity() =>
      OrderCar(brand: brand, model: model, year: year, vin: vin);
}

extension OrderCommentDtoMapper on OrderCommentDto {
  OrderComment toEntity() => OrderComment(
    id: id,
    title: title,
    message: message,
    type: type,
    createdAt: createdAt,
  );
}
