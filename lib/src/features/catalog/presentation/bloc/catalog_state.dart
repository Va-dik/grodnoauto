part of 'catalog_bloc.dart';

@freezed
sealed class CatalogState with _$CatalogState {
  const factory CatalogState.initial() = _CatalogStateInitial;
  const factory CatalogState.loading() = _CatalogStateLoading;
  const factory CatalogState.ready(
    CatalogPageResult page, {
    @Default(false) bool isLoadingMore,
    String? errorMessage,
  }) = _CatalogStateReady;
  const factory CatalogState.error(String message) = _CatalogStateError;
}
