import 'package:freezed_annotation/freezed_annotation.dart';

part 'catalog_filter_options.freezed.dart';

@freezed
sealed class CatalogFilterOption with _$CatalogFilterOption {
  const factory CatalogFilterOption({required int id, required String name}) =
      _CatalogFilterOption;
}

@freezed
sealed class CatalogAttributeFilter with _$CatalogAttributeFilter {
  const factory CatalogAttributeFilter({
    required String name,
    required String slug,
    required List<CatalogFilterOption> variants,
  }) = _CatalogAttributeFilter;
}

@freezed
sealed class CatalogFilterOptions with _$CatalogFilterOptions {
  const factory CatalogFilterOptions({
    @Default([]) List<CatalogFilterOption> brands,
    @Default([]) List<CatalogFilterOption> shops,
    @Default([]) List<CatalogFilterOption> metkas,
    @Default([]) List<CatalogAttributeFilter> attributes,
  }) = _CatalogFilterOptions;
}

@freezed
sealed class CatalogFilterSelection with _$CatalogFilterSelection {
  const factory CatalogFilterSelection({
    @Default([]) List<int> brandIds,
    @Default([]) List<int> shopIds,
    @Default([]) List<int> metkaIds,
    @Default({}) Map<String, List<int>> attributeVariantIds,
    double? minPrice,
    double? maxPrice,
    String? sort,
  }) = _CatalogFilterSelection;
}
