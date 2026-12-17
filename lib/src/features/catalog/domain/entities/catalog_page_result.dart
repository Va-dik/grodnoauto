import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/features/catalog/domain/entities/catalog_filter_options.dart';
import 'package:grodno_sto/src/features/catalog/domain/entities/catalog_product.dart';

part 'catalog_page_result.freezed.dart';

@freezed
sealed class CatalogPageResult with _$CatalogPageResult {
  const factory CatalogPageResult({
    required List<CatalogProduct> products,
    required int currentPage,
    required int lastPage,
    CatalogFilterOptions? filterOptions,
  }) = _CatalogPageResult;
}
