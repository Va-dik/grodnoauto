// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalog_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CatalogResponseDto _$CatalogResponseDtoFromJson(Map<String, dynamic> json) =>
    _CatalogResponseDto(
      success: json['success'] as bool?,
      data: json['data'] == null
          ? null
          : CatalogDataDto.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CatalogResponseDtoToJson(_CatalogResponseDto instance) =>
    <String, dynamic>{'success': instance.success, 'data': instance.data};

_CatalogDataDto _$CatalogDataDtoFromJson(Map<String, dynamic> json) =>
    _CatalogDataDto(
      products: json['products'] == null
          ? const []
          : _productsFromJson(json['products']),
      pagination: json['pagination'] == null
          ? null
          : CatalogPaginationDto.fromJson(
              json['pagination'] as Map<String, dynamic>,
            ),
      filters: json['filters'] == null
          ? null
          : CatalogFiltersDto.fromJson(json['filters'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CatalogDataDtoToJson(_CatalogDataDto instance) =>
    <String, dynamic>{
      'products': instance.products,
      'pagination': instance.pagination,
      'filters': instance.filters,
    };

_CatalogFiltersDto _$CatalogFiltersDtoFromJson(Map<String, dynamic> json) =>
    _CatalogFiltersDto(
      brands:
          (json['brands'] as List<dynamic>?)
              ?.map(
                (e) =>
                    CatalogFilterOptionDto.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
      metkas:
          (json['metkas'] as List<dynamic>?)
              ?.map(
                (e) =>
                    CatalogFilterOptionDto.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
      shops:
          (json['shops'] as List<dynamic>?)
              ?.map(
                (e) =>
                    CatalogFilterOptionDto.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
      filterAttributeVariant: json['filterAttributeVariant'] == null
          ? const []
          : _attributesFromJson(json['filterAttributeVariant']),
    );

Map<String, dynamic> _$CatalogFiltersDtoToJson(_CatalogFiltersDto instance) =>
    <String, dynamic>{
      'brands': instance.brands,
      'metkas': instance.metkas,
      'shops': instance.shops,
      'filterAttributeVariant': instance.filterAttributeVariant,
    };

_CatalogFilterOptionDto _$CatalogFilterOptionDtoFromJson(
  Map<String, dynamic> json,
) => _CatalogFilterOptionDto(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  slug: json['slug'] as String?,
  image: json['image'] as String?,
  colorBackground: json['colorBackground'] as String?,
  colorText: json['colorText'] as String?,
  city: json['city'] as String?,
);

Map<String, dynamic> _$CatalogFilterOptionDtoToJson(
  _CatalogFilterOptionDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'slug': instance.slug,
  'image': instance.image,
  'colorBackground': instance.colorBackground,
  'colorText': instance.colorText,
  'city': instance.city,
};

_CatalogAttributeFilterDto _$CatalogAttributeFilterDtoFromJson(
  Map<String, dynamic> json,
) => _CatalogAttributeFilterDto(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  slug: json['slug'] as String?,
  filter: _filterFlagFromJson(json['filter']),
  variants:
      (json['variants'] as List<dynamic>?)
          ?.map(
            (e) =>
                CatalogAttributeVariantDto.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
);

Map<String, dynamic> _$CatalogAttributeFilterDtoToJson(
  _CatalogAttributeFilterDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'slug': instance.slug,
  'filter': instance.filter,
  'variants': instance.variants,
};

_CatalogAttributeVariantDto _$CatalogAttributeVariantDtoFromJson(
  Map<String, dynamic> json,
) => _CatalogAttributeVariantDto(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
);

Map<String, dynamic> _$CatalogAttributeVariantDtoToJson(
  _CatalogAttributeVariantDto instance,
) => <String, dynamic>{'id': instance.id, 'name': instance.name};

_CatalogPaginationDto _$CatalogPaginationDtoFromJson(
  Map<String, dynamic> json,
) => _CatalogPaginationDto(
  currentPage: (json['current_page'] as num?)?.toInt(),
  lastPage: (json['last_page'] as num?)?.toInt(),
  perPage: (json['per_page'] as num?)?.toInt(),
  total: (json['total'] as num?)?.toInt(),
);

Map<String, dynamic> _$CatalogPaginationDtoToJson(
  _CatalogPaginationDto instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};
