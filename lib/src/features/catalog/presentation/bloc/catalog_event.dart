part of 'catalog_bloc.dart';

@freezed
class CatalogEvent with _$CatalogEvent {
  const factory CatalogEvent.loadCatalog() = _CatalogEventLoadCatalog;
  const factory CatalogEvent.loadMore() = _CatalogEventLoadMore;
  const factory CatalogEvent.refresh() = _CatalogEventRefresh;
  const factory CatalogEvent.reserveCar(CarCardModel car) =
      _CatalogEventReserveCar;
  const factory CatalogEvent.openCarDetails(CarCardModel car) =
      _CatalogEventOpenCarDetails;
}
