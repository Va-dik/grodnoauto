import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/catalog/domain/entities/catalog_brand.dart';
import 'package:grodno_sto/src/features/catalog/domain/entities/catalog_filter_options.dart';
import 'package:grodno_sto/src/features/catalog/domain/entities/catalog_page_result.dart';

abstract interface class CatalogRepository {
  Future<Result<List<CatalogBrand>>> getBrandHighlights();

  Future<Result<CatalogPageResult>> getCatalog({
    required int page,
    required int perPage,
    int? brandId,
    String? categorySlug,
    CatalogFilterSelection? filters,
    String? search,
  });
}
