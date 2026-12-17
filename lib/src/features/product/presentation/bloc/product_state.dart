part of 'product_bloc.dart';

@freezed
sealed class ProductState with _$ProductState {
  const factory ProductState.initial() = _ProductInitial;
  const factory ProductState.loading() = _ProductLoading;
  const factory ProductState.loaded(
    ProductDetails product, {
    double? usdExchangeRate,
  }) = _ProductLoaded;
  const factory ProductState.failure(String message, String slug) =
      _ProductFailure;
}
