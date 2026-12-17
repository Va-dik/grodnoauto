import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/features/product/domain/entities/product_details.dart';

part 'product_details_response_dto.freezed.dart';
part 'product_details_response_dto.g.dart';

double? _numberFromJson(Object? value) {
  if (value is num) return value.toDouble();
  if (value is String) return double.tryParse(value);
  return null;
}

bool _boolFromJson(Object? value) =>
    value == true ||
    value == 1 ||
    value == '1' ||
    (value is String && value.toLowerCase() == 'true');

/// Единый толерантный парсинг bool из ответа сайта (true/1/'1'/'true'
/// в любом регистре). Используется и DTO (fromJson), и ручным чтением
/// `test_drive_available` в data source: generated .g.dart/.freezed.dart
/// DTO в дереве нет, поле в DTO добавить без build_runner нельзя —
/// после генерации флаг переедет в DTO с этим же парсером.
bool parseProductBool(Object? value) => _boolFromJson(value);

bool? _nullableBoolFromJson(Object? value) => switch (value) {
  bool flag => flag,
  num number => number != 0,
  String text => text == '1' || text.toLowerCase() == 'true',
  _ => null,
};

List<ProductDetailsMetkaDto> _metkasFromJson(Object? json) {
  final values = switch (json) {
    List<dynamic> metkas => metkas,
    Map<dynamic, dynamic> metkas => metkas.values.toList(),
    _ => const <dynamic>[],
  };

  return values
      .whereType<Map<String, dynamic>>()
      .map(ProductDetailsMetkaDto.fromJson)
      .toList();
}

@freezed
sealed class ProductDetailsResponseDto with _$ProductDetailsResponseDto {
  const factory ProductDetailsResponseDto({
    bool? success,
    ProductDetailsDataDto? data,
  }) = _ProductDetailsResponseDto;

  factory ProductDetailsResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailsResponseDtoFromJson(json);
}

@freezed
sealed class ProductDetailsDataDto with _$ProductDetailsDataDto {
  const factory ProductDetailsDataDto({ProductDetailsDto? product}) =
      _ProductDetailsDataDto;

  factory ProductDetailsDataDto.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailsDataDtoFromJson(json);
}

@freezed
sealed class ProductDetailsDto with _$ProductDetailsDto {
  const factory ProductDetailsDto({
    required int id,
    required String name,
    required String slug,
    @JsonKey(name: 'promo_url') String? promoUrl,
    String? description,
    String? sostav,
    @JsonKey(name: 'dop_info') String? additionalInfo,
    String? image,
    @JsonKey(name: 'main_image') String? mainImage,
    @Default([]) List<String> gallery,
    @JsonKey(name: 'shop_price', fromJson: _numberFromJson) double? shopPrice,
    @JsonKey(name: 'shop_products_web')
    @Default([])
    List<ProductShopPriceDto> shopProductsWeb,
    @JsonKey(fromJson: _metkasFromJson)
    @Default([])
    List<ProductDetailsMetkaDto> metkas,
    ProductBrandDto? brand,
    ProductCategoryDto? category,
    @Default([]) List<ProductAttributeDto> attributes,
  }) = _ProductDetailsDto;

  factory ProductDetailsDto.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailsDtoFromJson(json);
}

@freezed
sealed class ProductDetailsMetkaDto with _$ProductDetailsMetkaDto {
  const factory ProductDetailsMetkaDto({
    int? id,
    String? name,
    String? colorBackground,
    String? colorText,
    String? image,
    int? order,
    @JsonKey(name: 'activeMain', fromJson: _nullableBoolFromJson)
    bool? activeMain,
  }) = _ProductDetailsMetkaDto;

  factory ProductDetailsMetkaDto.fromJson(Map<String, dynamic> json) =>
      _$ProductDetailsMetkaDtoFromJson(json);
}

@freezed
sealed class ProductShopPriceDto with _$ProductShopPriceDto {
  const factory ProductShopPriceDto({
    @JsonKey(fromJson: _numberFromJson) double? price,
    @JsonKey(name: 'discounted_price', fromJson: _numberFromJson)
    double? discountedPrice,
    @JsonKey(name: 'in_stock', fromJson: _boolFromJson)
    @Default(false)
    bool inStock,
    int? quantity,
  }) = _ProductShopPriceDto;

  factory ProductShopPriceDto.fromJson(Map<String, dynamic> json) =>
      _$ProductShopPriceDtoFromJson(json);
}

@freezed
sealed class ProductBrandDto with _$ProductBrandDto {
  const factory ProductBrandDto({String? name}) = _ProductBrandDto;

  factory ProductBrandDto.fromJson(Map<String, dynamic> json) =>
      _$ProductBrandDtoFromJson(json);
}

@freezed
sealed class ProductCategoryDto with _$ProductCategoryDto {
  const factory ProductCategoryDto({String? name}) = _ProductCategoryDto;

  factory ProductCategoryDto.fromJson(Map<String, dynamic> json) =>
      _$ProductCategoryDtoFromJson(json);
}

@freezed
sealed class ProductAttributeDto with _$ProductAttributeDto {
  const factory ProductAttributeDto({
    String? name,
    String? slug,
    @Default([]) List<ProductAttributeVariantDto> variants,
  }) = _ProductAttributeDto;

  factory ProductAttributeDto.fromJson(Map<String, dynamic> json) =>
      _$ProductAttributeDtoFromJson(json);
}

@freezed
sealed class ProductAttributeVariantDto with _$ProductAttributeVariantDto {
  const factory ProductAttributeVariantDto({
    String? name,
    ProductAttributeVariantPivotDto? pivot,
  }) = _ProductAttributeVariantDto;

  factory ProductAttributeVariantDto.fromJson(Map<String, dynamic> json) =>
      _$ProductAttributeVariantDtoFromJson(json);
}

@freezed
sealed class ProductAttributeVariantPivotDto
    with _$ProductAttributeVariantPivotDto {
  const factory ProductAttributeVariantPivotDto({
    @JsonKey(name: 'product_id') int? productId,
  }) = _ProductAttributeVariantPivotDto;

  factory ProductAttributeVariantPivotDto.fromJson(Map<String, dynamic> json) =>
      _$ProductAttributeVariantPivotDtoFromJson(json);
}

extension ProductDetailsDtoMapper on ProductDetailsDto {
  ProductDetails toEntity() {
    final basePrice =
        shopPrice ??
        (shopProductsWeb.isEmpty ? null : shopProductsWeb.first.price);
    double? discountedPrice;
    for (final shopPrice in shopProductsWeb) {
      final candidate = shopPrice.discountedPrice;
      if (candidate != null && candidate > 0) {
        discountedPrice = candidate;
        break;
      }
    }
    final isPriceReduced =
        basePrice != null &&
        discountedPrice != null &&
        discountedPrice < basePrice;
    final specifications = attributes
        .map((attribute) {
          final values = attribute.variants
              .where((variant) {
                final productId = variant.pivot?.productId;
                return productId == null || productId == id;
              })
              .map((variant) => variant.name)
              .whereType<String>()
              .toList();
          if (attribute.name == null || values.isEmpty) return null;
          return ProductSpecification(
            name: attribute.name!,
            value: values.join(', '),
            group: _specificationGroup(attribute.slug),
          );
        })
        .whereType<ProductSpecification>()
        .toList();

    return ProductDetails(
      id: id,
      name: name,
      slug: slug,
      promoUrl: promoUrl,
      description: description,
      sostav: sostav,
      additionalInfo: additionalInfo,
      brandName: brand?.name,
      categoryName: category?.name,
      images: gallery.isNotEmpty
          ? gallery
          : [
              if (image?.isNotEmpty == true) image!,
              if (mainImage?.isNotEmpty == true) mainImage!,
            ],
      price: isPriceReduced ? discountedPrice : basePrice,
      originalPrice: isPriceReduced ? basePrice : null,
      isAvailable: shopProductsWeb.any(
        (shop) => shop.inStock || (shop.quantity ?? 0) > 0,
      ),
      isPriceReduced: isPriceReduced,
      metkas: metkas
          .where((metka) => metka.name?.trim().isNotEmpty == true)
          .map(
            (metka) => ProductDetailsMetka(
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
      specifications: specifications,
    );
  }

  ProductSpecificationGroup _specificationGroup(String? slug) => switch (slug) {
    'model' ||
    'komplektaciya' ||
    'modifikaciya' => ProductSpecificationGroup.modification,
    'obem-dvigatelia' ||
    'tip-dvigatelia' ||
    'moshhnost' ||
    'maksimalnyi-krutiashhii-moment' ||
    'maksimalnaia-moshhnost-kvt' => ProductSpecificationGroup.engine,
    _ => ProductSpecificationGroup.technical,
  };
}
