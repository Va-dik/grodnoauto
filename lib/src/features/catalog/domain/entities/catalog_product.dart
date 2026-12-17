import 'package:freezed_annotation/freezed_annotation.dart';

part 'catalog_product.freezed.dart';

@freezed
sealed class CatalogProduct with _$CatalogProduct {
  const factory CatalogProduct({
    required int id,
    required String name,
    required String slug,
    String? promoUrl,
    String? description,
    double? price,
    double? originalPrice,
    @Default([]) List<String> imageUrls,
    @Default(false) bool isPriceReduced,
    @Default(false) bool isAvailable,
    String? brandName,
    String? categoryName,
    String? categorySlug,
    @Default([]) List<String> characteristics,
    @Default([]) List<CatalogProductMetka> metkas,
  }) = _CatalogProduct;
}

@freezed
sealed class CatalogProductMetka with _$CatalogProductMetka {
  const factory CatalogProductMetka({
    int? id,
    required String name,
    String? colorBackground,
    String? colorText,
    String? image,
    int? order,
    bool? activeMain,
  }) = _CatalogProductMetka;
}
