part of 'catalog_bloc.dart';

@freezed
sealed class CatalogEvent with _$CatalogEvent {
  const factory CatalogEvent.loadCatalog() = _CatalogEventLoadCatalog;
  const factory CatalogEvent.loadMore() = _CatalogEventLoadMore;
  const factory CatalogEvent.refresh() = _CatalogEventRefresh;
  const factory CatalogEvent.search(String query) = _CatalogEventSearch;
  const factory CatalogEvent.applyFilters(CatalogFilterSelection filters) =
      _CatalogEventApplyFilters;
}
