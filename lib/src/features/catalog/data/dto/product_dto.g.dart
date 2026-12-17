// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductDto _$ProductDtoFromJson(Map<String, dynamic> json) => _ProductDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  slug: json['slug'] as String,
  promoUrl: json['promo_url'] as String?,
  description: json['description'] as String?,
  price: (json['price'] as num?)?.toDouble(),
  image: json['image'] as String?,
  mainImage: json['main_image'] as String?,
  gallery:
      (json['gallery'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  shopPrice: _priceFromJson(json['shop_price']),
  shopProductsWeb:
      (json['shop_products_web'] as List<dynamic>?)
          ?.map((e) => ShopProductPriceDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  metkas: json['metkas'] == null ? const [] : _metkasFromJson(json['metkas']),
  brand: json['brand'] == null
      ? null
      : BrandSummaryDto.fromJson(json['brand'] as Map<String, dynamic>),
  category: json['category'] == null
      ? null
      : CategorySummaryDto.fromJson(json['category'] as Map<String, dynamic>),
  attributes:
      (json['attributes'] as List<dynamic>?)
          ?.map((e) => ProductAttributeDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$ProductDtoToJson(_ProductDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'slug': instance.slug,
      'promo_url': instance.promoUrl,
      'description': instance.description,
      'price': instance.price,
      'image': instance.image,
      'main_image': instance.mainImage,
      'gallery': instance.gallery,
      'shop_price': instance.shopPrice,
      'shop_products_web': instance.shopProductsWeb,
      'metkas': instance.metkas,
      'brand': instance.brand,
      'category': instance.category,
      'attributes': instance.attributes,
    };

_ProductMetkaDto _$ProductMetkaDtoFromJson(Map<String, dynamic> json) =>
    _ProductMetkaDto(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      colorBackground: json['colorBackground'] as String?,
      colorText: json['colorText'] as String?,
      image: json['image'] as String?,
      order: (json['order'] as num?)?.toInt(),
      activeMain: _boolFromJson(json['activeMain']),
    );

Map<String, dynamic> _$ProductMetkaDtoToJson(_ProductMetkaDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'colorBackground': instance.colorBackground,
      'colorText': instance.colorText,
      'image': instance.image,
      'order': instance.order,
      'activeMain': instance.activeMain,
    };

_ShopProductPriceDto _$ShopProductPriceDtoFromJson(Map<String, dynamic> json) =>
    _ShopProductPriceDto(
      price: const _NullablePriceConverter().fromJson(json['price']),
      discountedPrice: _priceFromJson(json['discounted_price']),
      inStock: json['in_stock'] == null
          ? false
          : _boolFromJson(json['in_stock']),
      quantity: (json['quantity'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ShopProductPriceDtoToJson(
  _ShopProductPriceDto instance,
) => <String, dynamic>{
  'price': const _NullablePriceConverter().toJson(instance.price),
  'discounted_price': instance.discountedPrice,
  'in_stock': instance.inStock,
  'quantity': instance.quantity,
};

_ProductAttributeDto _$ProductAttributeDtoFromJson(Map<String, dynamic> json) =>
    _ProductAttributeDto(
      name: json['name'] as String?,
      slug: json['slug'] as String?,
      variants:
          (json['variants'] as List<dynamic>?)
              ?.map(
                (e) => AttributeVariantDto.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    );

Map<String, dynamic> _$ProductAttributeDtoToJson(
  _ProductAttributeDto instance,
) => <String, dynamic>{
  'name': instance.name,
  'slug': instance.slug,
  'variants': instance.variants,
};

_AttributeVariantDto _$AttributeVariantDtoFromJson(Map<String, dynamic> json) =>
    _AttributeVariantDto(
      name: json['name'] as String?,
      pivot: json['pivot'] == null
          ? null
          : AttributeVariantPivotDto.fromJson(
              json['pivot'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$AttributeVariantDtoToJson(
  _AttributeVariantDto instance,
) => <String, dynamic>{'name': instance.name, 'pivot': instance.pivot};

_AttributeVariantPivotDto _$AttributeVariantPivotDtoFromJson(
  Map<String, dynamic> json,
) =>
    _AttributeVariantPivotDto(productId: (json['product_id'] as num?)?.toInt());

Map<String, dynamic> _$AttributeVariantPivotDtoToJson(
  _AttributeVariantPivotDto instance,
) => <String, dynamic>{'product_id': instance.productId};

_BrandSummaryDto _$BrandSummaryDtoFromJson(Map<String, dynamic> json) =>
    _BrandSummaryDto(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
    );

Map<String, dynamic> _$BrandSummaryDtoToJson(_BrandSummaryDto instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

_CategorySummaryDto _$CategorySummaryDtoFromJson(Map<String, dynamic> json) =>
    _CategorySummaryDto(
      name: json['name'] as String?,
      slug: json['slug'] as String?,
    );

Map<String, dynamic> _$CategorySummaryDtoToJson(_CategorySummaryDto instance) =>
    <String, dynamic>{'name': instance.name, 'slug': instance.slug};
