import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/features/catalog/data/dto/product_dto.dart';

part 'catalog_response_dto.freezed.dart';
part 'catalog_response_dto.g.dart';

List<CatalogAttributeFilterDto> _attributesFromJson(Object? json) {
  final values = switch (json) {
    List<dynamic> attributes => attributes,
    Map<dynamic, dynamic> attributes => attributes.values.toList(),
    _ => const <dynamic>[],
  };

  return values
      .whereType<Map<String, dynamic>>()
      .map(CatalogAttributeFilterDto.fromJson)
      .toList();
}

List<ProductDto> _productsFromJson(Object? json) {
  final values = switch (json) {
    List<dynamic> products => products,
    Map<dynamic, dynamic> products => products.values.toList(),
    _ => const <dynamic>[],
  };

  return values
      .whereType<Map<String, dynamic>>()
      .map(ProductDto.fromJson)
      .toList();
}

bool? _filterFlagFromJson(Object? value) => switch (value) {
  bool flag => flag,
  num number => number != 0,
  String text => text == '1' || text.toLowerCase() == 'true',
  _ => null,
};

@freezed
sealed class CatalogResponseDto with _$CatalogResponseDto {
  const factory CatalogResponseDto({bool? success, CatalogDataDto? data}) =
      _CatalogResponseDto;

  factory CatalogResponseDto.fromJson(Map<String, dynamic> json) =>
      _$CatalogResponseDtoFromJson(json);
}

@freezed
sealed class CatalogDataDto with _$CatalogDataDto {
  const factory CatalogDataDto({
    @JsonKey(fromJson: _productsFromJson)
    @Default([])
    List<ProductDto> products,
    CatalogPaginationDto? pagination,
    CatalogFiltersDto? filters,
  }) = _CatalogDataDto;

  factory CatalogDataDto.fromJson(Map<String, dynamic> json) =>
      _$CatalogDataDtoFromJson(json);
}

@freezed
sealed class CatalogFiltersDto with _$CatalogFiltersDto {
  const factory CatalogFiltersDto({
    @Default([]) List<CatalogFilterOptionDto> brands,
    @Default([]) List<CatalogFilterOptionDto> metkas,
    @Default([]) List<CatalogFilterOptionDto> shops,
    @JsonKey(fromJson: _attributesFromJson)
    @Default([])
    List<CatalogAttributeFilterDto> filterAttributeVariant,
  }) = _CatalogFiltersDto;

  factory CatalogFiltersDto.fromJson(Map<String, dynamic> json) =>
      _$CatalogFiltersDtoFromJson(json);
}

@freezed
sealed class CatalogFilterOptionDto with _$CatalogFilterOptionDto {
  const factory CatalogFilterOptionDto({
    int? id,
    String? name,
    String? slug,
    String? image,
    @JsonKey(name: 'colorBackground') String? colorBackground,
    @JsonKey(name: 'colorText') String? colorText,
    String? city,
  }) = _CatalogFilterOptionDto;

  factory CatalogFilterOptionDto.fromJson(Map<String, dynamic> json) =>
      _$CatalogFilterOptionDtoFromJson(json);
}

@freezed
sealed class CatalogAttributeFilterDto with _$CatalogAttributeFilterDto {
  const factory CatalogAttributeFilterDto({
    int? id,
    String? name,
    String? slug,
    @JsonKey(fromJson: _filterFlagFromJson) bool? filter,
    @Default([]) List<CatalogAttributeVariantDto> variants,
  }) = _CatalogAttributeFilterDto;

  factory CatalogAttributeFilterDto.fromJson(Map<String, dynamic> json) =>
      _$CatalogAttributeFilterDtoFromJson(json);
}

@freezed
sealed class CatalogAttributeVariantDto with _$CatalogAttributeVariantDto {
  const factory CatalogAttributeVariantDto({int? id, String? name}) =
      _CatalogAttributeVariantDto;

  factory CatalogAttributeVariantDto.fromJson(Map<String, dynamic> json) =>
      _$CatalogAttributeVariantDtoFromJson(json);
}

@freezed
sealed class CatalogPaginationDto with _$CatalogPaginationDto {
  const factory CatalogPaginationDto({
    @JsonKey(name: 'current_page') int? currentPage,
    @JsonKey(name: 'last_page') int? lastPage,
    @JsonKey(name: 'per_page') int? perPage,
    int? total,
  }) = _CatalogPaginationDto;

  factory CatalogPaginationDto.fromJson(Map<String, dynamic> json) =>
      _$CatalogPaginationDtoFromJson(json);
}
