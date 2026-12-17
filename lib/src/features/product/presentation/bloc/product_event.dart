part of 'product_bloc.dart';

@freezed
sealed class ProductEvent with _$ProductEvent {
  const factory ProductEvent.load(String slug) = _LoadProduct;
  const factory ProductEvent.retry(String slug) = _RetryProduct;
}
