import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/catalog/domain/entities/catalog_brand.dart';
import 'package:grodno_sto/src/features/catalog/domain/repositories/catalog_repository.dart';

part 'catalog_brands_bloc.freezed.dart';

@freezed
sealed class CatalogBrandsEvent with _$CatalogBrandsEvent {
  const factory CatalogBrandsEvent.load() = _CatalogBrandsLoad;
}

@freezed
sealed class CatalogBrandsState with _$CatalogBrandsState {
  const factory CatalogBrandsState.initial() = _CatalogBrandsInitial;
  const factory CatalogBrandsState.loading() = _CatalogBrandsLoading;
  const factory CatalogBrandsState.ready(List<CatalogBrand> brands) =
      _CatalogBrandsReady;
  const factory CatalogBrandsState.error(String message) = _CatalogBrandsError;
}

class CatalogBrandsBloc extends Bloc<CatalogBrandsEvent, CatalogBrandsState> {
  CatalogBrandsBloc({required this._repository})
    : super(const CatalogBrandsState.initial()) {
    on<CatalogBrandsEvent>((event, emit) async {
      switch (event) {
        case _CatalogBrandsLoad():
          emit(const CatalogBrandsState.loading());
          final result = await _repository.getBrandHighlights();
          result.when(
            success: (brands) => emit(CatalogBrandsState.ready(brands)),
            failure: (message) => emit(CatalogBrandsState.error(message)),
          );
      }
    });
  }

  final CatalogRepository _repository;
}
