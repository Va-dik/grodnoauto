part of 'catalog_bloc.dart';

@freezed
class CatalogState with _$CatalogState {
  const factory CatalogState.initial() = _CatalogStateInitial;
  const factory CatalogState.loading() = _CatalogStateLoading;
  const factory CatalogState.ready(List<CarCardModel> cars) =
      _CatalogStateReady;
  const factory CatalogState.error(String message) = _CatalogStateError;
}
