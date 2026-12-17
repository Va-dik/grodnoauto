import 'package:freezed_annotation/freezed_annotation.dart';

part 'catalog_brand.freezed.dart';

@freezed
sealed class CatalogBrand with _$CatalogBrand {
  const factory CatalogBrand({
    required int id,
    required String name,
    required int modelsAmount,
    String? imageUrl,
  }) = _CatalogBrand;
}
