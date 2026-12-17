import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/features/catalog/domain/entities/catalog_product.dart';

part 'product_dto.freezed.dart';
part 'product_dto.g.dart';

double? _priceFromJson(Object? value) {
  if (value is num) return value.toDouble();
  if (value is String) return double.tryParse(value);
  return null;
}

bool _boolFromJson(Object? value) =>
    value == true ||
    value == 1 ||
    value == '1' ||
    (value is String && value.toLowerCase() == 'true');

List<ProductMetkaDto> _metkasFromJson(Object? json) {
  final values = switch (json) {
    List<dynamic> metkas => metkas,
    Map<dynamic, dynamic> metkas => metkas.values.toList(),
    _ => const <dynamic>[],
  };

  return values
      .whereType<Map<String, dynamic>>()
      .map(ProductMetkaDto.fromJson)
      .toList();
}

@freezed
sealed class ProductDto with _$ProductDto {
  const factory ProductDto({
    required int id,
    required String name,
    required String slug,
    @JsonKey(name: 'promo_url') String? promoUrl,
    String? description,
    double? price,
    String? image,
    @JsonKey(name: 'main_image') String? mainImage,
    @Default([]) List<String> gallery,
    @JsonKey(name: 'shop_price', fromJson: _priceFromJson) double? shopPrice,
    @JsonKey(name: 'shop_products_web')
    @Default([])
    List<ShopProductPriceDto> shopProductsWeb,
    @JsonKey(fromJson: _metkasFromJson)
    @Default([])
    List<ProductMetkaDto> metkas,
    BrandSummaryDto? brand,
    CategorySummaryDto? category,
    @Default([]) List<ProductAttributeDto> attributes,
  }) = _ProductDto;

  factory ProductDto.fromJson(Map<String, dynamic> json) =>
      _$ProductDtoFromJson(json);
}

@freezed
sealed class ProductMetkaDto with _$ProductMetkaDto {
  const factory ProductMetkaDto({
    int? id,
    String? name,
    String? colorBackground,
    String? colorText,
    String? image,
    int? order,
    @JsonKey(name: 'activeMain', fromJson: _boolFromJson) bool? activeMain,
  }) = _ProductMetkaDto;

  factory ProductMetkaDto.fromJson(Map<String, dynamic> json) =>
      _$ProductMetkaDtoFromJson(json);
}

@freezed
sealed class ShopProductPriceDto with _$ShopProductPriceDto {
  const factory ShopProductPriceDto({
    @_NullablePriceConverter() double? price,
    @JsonKey(name: 'discounted_price', fromJson: _priceFromJson)
    double? discountedPrice,
    @JsonKey(name: 'in_stock', fromJson: _boolFromJson)
    @Default(false)
    bool inStock,
    int? quantity,
  }) = _ShopProductPriceDto;

  factory ShopProductPriceDto.fromJson(Map<String, dynamic> json) =>
      _$ShopProductPriceDtoFromJson(json);
}

class _NullablePriceConverter implements JsonConverter<double?, Object?> {
  const _NullablePriceConverter();

  @override
  double? fromJson(Object? value) => _priceFromJson(value);

  @override
  Object? toJson(double? value) => value;
}

@freezed
sealed class ProductAttributeDto with _$ProductAttributeDto {
  const factory ProductAttributeDto({
    String? name,
    String? slug,
    @Default([]) List<AttributeVariantDto> variants,
  }) = _ProductAttributeDto;

  factory ProductAttributeDto.fromJson(Map<String, dynamic> json) =>
      _$ProductAttributeDtoFromJson(json);
}

@freezed
sealed class AttributeVariantDto with _$AttributeVariantDto {
  const factory AttributeVariantDto({
    String? name,
    AttributeVariantPivotDto? pivot,
  }) = _AttributeVariantDto;

  factory AttributeVariantDto.fromJson(Map<String, dynamic> json) =>
      _$AttributeVariantDtoFromJson(json);
}

@freezed
sealed class AttributeVariantPivotDto with _$AttributeVariantPivotDto {
  const factory AttributeVariantPivotDto({
    @JsonKey(name: 'product_id') int? productId,
  }) = _AttributeVariantPivotDto;

  factory AttributeVariantPivotDto.fromJson(Map<String, dynamic> json) =>
      _$AttributeVariantPivotDtoFromJson(json);
}

@freezed
sealed class BrandSummaryDto with _$BrandSummaryDto {
  const factory BrandSummaryDto({int? id, String? name}) = _BrandSummaryDto;

  factory BrandSummaryDto.fromJson(Map<String, dynamic> json) =>
      _$BrandSummaryDtoFromJson(json);
}

@freezed
sealed class CategorySummaryDto with _$CategorySummaryDto {
  const factory CategorySummaryDto({String? name, String? slug}) =
      _CategorySummaryDto;

  factory CategorySummaryDto.fromJson(Map<String, dynamic> json) =>
      _$CategorySummaryDtoFromJson(json);
}

extension ProductDtoMapper on ProductDto {
  CatalogProduct toEntity() {
    const characteristicPriority = <String, int>{
      'god-vypuska': 0,
      'obem-dvigatelia': 1,
      'moshhnost': 2,
      'korobka-peredac': 3,
      'tip-dvigatelia': 4,
      'privod': 5,
      'zapas-xoda-na-elektricestve': 6,
      'emkost-batarei': 7,
      'tip-kuzova': 8,
      'kolicestvo-mest': 9,
    };
    final characteristicEntries = <({int priority, int index, String text})>[];

    for (var index = 0; index < attributes.length; index++) {
      final attribute = attributes[index];
      if (attribute.slug == 'model') continue;

      final values = attribute.variants
          .where((variant) {
            final productId = variant.pivot?.productId;
            return productId == null || productId == id;
          })
          .map((variant) => variant.name)
          .whereType<String>()
          .toList();
      if (values.isEmpty) continue;

      final name = attribute.name;
      characteristicEntries.add((
        priority: characteristicPriority[attribute.slug] ?? 100,
        index: index,
        text: name == null || name.isEmpty
            ? values.join(', ')
            : '$name: ${values.join(', ')}',
      ));
    }

    characteristicEntries.sort((left, right) {
      final priorityComparison = left.priority.compareTo(right.priority);
      return priorityComparison != 0
          ? priorityComparison
          : left.index.compareTo(right.index);
    });
    final characteristics = characteristicEntries
        .take(6)
        .map((entry) => entry.text)
        .toList();

    final basePrice = price ?? shopPrice;
    double? reducedPrice;
    for (final shopProduct in shopProductsWeb) {
      final candidate = shopProduct.discountedPrice;
      if (candidate != null && candidate > 0) {
        reducedPrice = candidate;
        break;
      }
    }
    final hasPriceReduction =
        basePrice != null && reducedPrice != null && reducedPrice < basePrice;
    final isAvailable = shopProductsWeb.any(
      (shopProduct) => shopProduct.inStock || (shopProduct.quantity ?? 0) > 0,
    );

    return CatalogProduct(
      id: id,
      name: name,
      slug: slug,
      promoUrl: promoUrl,
      description: description,
      price: hasPriceReduction ? reducedPrice : basePrice,
      originalPrice: hasPriceReduction ? basePrice : null,
      isAvailable: isAvailable,
      imageUrls: gallery.isNotEmpty
          ? gallery
          : [
              if (image?.isNotEmpty == true) image!,
              if (mainImage?.isNotEmpty == true) mainImage!,
            ],
      isPriceReduced: hasPriceReduction,
      brandName: brand?.name,
      categoryName: category?.name,
      categorySlug: category?.slug,
      characteristics: characteristics,
      metkas: metkas
          .where((metka) => metka.name?.trim().isNotEmpty == true)
          .map(
            (metka) => CatalogProductMetka(
              id: metka.id,
              name: metka.name!.trim(),
              colorBackground: metka.colorBackground,
              colorText: metka.colorText,
              image: metka.image,
              order: metka.order,
              activeMain: metka.activeMain,
            ),
          )
          .toList(growable: false),
    );
  }
}
