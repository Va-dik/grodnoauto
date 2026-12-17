// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_details_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductDetailsResponseDto _$ProductDetailsResponseDtoFromJson(
  Map<String, dynamic> json,
) => _ProductDetailsResponseDto(
  success: json['success'] as bool?,
  data: json['data'] == null
      ? null
      : ProductDetailsDataDto.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ProductDetailsResponseDtoToJson(
  _ProductDetailsResponseDto instance,
) => <String, dynamic>{'success': instance.success, 'data': instance.data};

_ProductDetailsDataDto _$ProductDetailsDataDtoFromJson(
  Map<String, dynamic> json,
) => _ProductDetailsDataDto(
  product: json['product'] == null
      ? null
      : ProductDetailsDto.fromJson(json['product'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ProductDetailsDataDtoToJson(
  _ProductDetailsDataDto instance,
) => <String, dynamic>{'product': instance.product};

_ProductDetailsDto _$ProductDetailsDtoFromJson(
  Map<String, dynamic> json,
) => _ProductDetailsDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  slug: json['slug'] as String,
  promoUrl: json['promo_url'] as String?,
  description: json['description'] as String?,
  sostav: json['sostav'] as String?,
  additionalInfo: json['dop_info'] as String?,
  image: json['image'] as String?,
  mainImage: json['main_image'] as String?,
  gallery:
      (json['gallery'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  shopPrice: _numberFromJson(json['shop_price']),
  shopProductsWeb:
      (json['shop_products_web'] as List<dynamic>?)
          ?.map((e) => ProductShopPriceDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  metkas: json['metkas'] == null ? const [] : _metkasFromJson(json['metkas']),
  brand: json['brand'] == null
      ? null
      : ProductBrandDto.fromJson(json['brand'] as Map<String, dynamic>),
  category: json['category'] == null
      ? null
      : ProductCategoryDto.fromJson(json['category'] as Map<String, dynamic>),
  attributes:
      (json['attributes'] as List<dynamic>?)
          ?.map((e) => ProductAttributeDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$ProductDetailsDtoToJson(_ProductDetailsDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'slug': instance.slug,
      'promo_url': instance.promoUrl,
      'description': instance.description,
      'sostav': instance.sostav,
      'dop_info': instance.additionalInfo,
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

_ProductDetailsMetkaDto _$ProductDetailsMetkaDtoFromJson(
  Map<String, dynamic> json,
) => _ProductDetailsMetkaDto(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  colorBackground: json['colorBackground'] as String?,
  colorText: json['colorText'] as String?,
  image: json['image'] as String?,
  order: (json['order'] as num?)?.toInt(),
  activeMain: _nullableBoolFromJson(json['activeMain']),
);

Map<String, dynamic> _$ProductDetailsMetkaDtoToJson(
  _ProductDetailsMetkaDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'colorBackground': instance.colorBackground,
  'colorText': instance.colorText,
  'image': instance.image,
  'order': instance.order,
  'activeMain': instance.activeMain,
};

_ProductShopPriceDto _$ProductShopPriceDtoFromJson(Map<String, dynamic> json) =>
    _ProductShopPriceDto(
      price: _numberFromJson(json['price']),
      discountedPrice: _numberFromJson(json['discounted_price']),
      inStock: json['in_stock'] == null
          ? false
          : _boolFromJson(json['in_stock']),
      quantity: (json['quantity'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ProductShopPriceDtoToJson(
  _ProductShopPriceDto instance,
) => <String, dynamic>{
  'price': instance.price,
  'discounted_price': instance.discountedPrice,
  'in_stock': instance.inStock,
  'quantity': instance.quantity,
};

_ProductBrandDto _$ProductBrandDtoFromJson(Map<String, dynamic> json) =>
    _ProductBrandDto(name: json['name'] as String?);

Map<String, dynamic> _$ProductBrandDtoToJson(_ProductBrandDto instance) =>
    <String, dynamic>{'name': instance.name};

_ProductCategoryDto _$ProductCategoryDtoFromJson(Map<String, dynamic> json) =>
    _ProductCategoryDto(name: json['name'] as String?);

Map<String, dynamic> _$ProductCategoryDtoToJson(_ProductCategoryDto instance) =>
    <String, dynamic>{'name': instance.name};

_ProductAttributeDto _$ProductAttributeDtoFromJson(Map<String, dynamic> json) =>
    _ProductAttributeDto(
      name: json['name'] as String?,
      slug: json['slug'] as String?,
      variants:
          (json['variants'] as List<dynamic>?)
              ?.map(
                (e) => ProductAttributeVariantDto.fromJson(
                  e as Map<String, dynamic>,
                ),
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

_ProductAttributeVariantDto _$ProductAttributeVariantDtoFromJson(
  Map<String, dynamic> json,
) => _ProductAttributeVariantDto(
  name: json['name'] as String?,
  pivot: json['pivot'] == null
      ? null
      : ProductAttributeVariantPivotDto.fromJson(
          json['pivot'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$ProductAttributeVariantDtoToJson(
  _ProductAttributeVariantDto instance,
) => <String, dynamic>{'name': instance.name, 'pivot': instance.pivot};

_ProductAttributeVariantPivotDto _$ProductAttributeVariantPivotDtoFromJson(
  Map<String, dynamic> json,
) => _ProductAttributeVariantPivotDto(
  productId: (json['product_id'] as num?)?.toInt(),
);

Map<String, dynamic> _$ProductAttributeVariantPivotDtoToJson(
  _ProductAttributeVariantPivotDto instance,
) => <String, dynamic>{'product_id': instance.productId};
