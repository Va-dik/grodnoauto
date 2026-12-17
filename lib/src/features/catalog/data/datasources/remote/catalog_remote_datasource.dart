import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/api_client/enum/http_method_enum.dart';
import 'package:grodno_sto/src/features/catalog/data/dto/catalog_response_dto.dart';
import 'package:grodno_sto/src/features/catalog/domain/entities/catalog_filter_options.dart';

Map<String, dynamic> buildCatalogQueryParameters({
  required int page,
  required int perPage,
  int? brandId,
  CatalogFilterSelection? filters,
}) {
  final selectedBrandIds = {
    if (brandId != null) brandId,
    ...?filters?.brandIds,
  };
  final queryParameters = <String, dynamic>{
    'page': page,
    'perPage': perPage,
    if (selectedBrandIds.isNotEmpty) 'brandIds': selectedBrandIds.join(','),
  };
  if (filters != null) {
    if (filters.shopIds.isNotEmpty) {
      queryParameters['shopId'] = filters.shopIds.join(',');
    }
    if (filters.metkaIds.isNotEmpty) {
      queryParameters['metkaIds'] = filters.metkaIds.join(',');
    }
    if (filters.minPrice != null) {
      queryParameters['min-price'] = filters.minPrice;
    }
    if (filters.maxPrice != null) {
      queryParameters['max-price'] = filters.maxPrice;
    }
    if (filters.sort != null) {
      queryParameters['sort'] = filters.sort;
    }
    for (final entry in filters.attributeVariantIds.entries) {
      if (entry.value.isNotEmpty) {
        queryParameters['${entry.key}Ids'] = entry.value.join(',');
      }
    }
  }
  return queryParameters;
}

abstract interface class CatalogRemoteDataSource {
  Future<CatalogResponseDto> getCatalog({
    required int page,
    required int perPage,
    int? brandId,
    CatalogFilterSelection? filters,
  });
}

final class CatalogRemoteDataSourceImpl implements CatalogRemoteDataSource {
  CatalogRemoteDataSourceImpl({required this._apiClient});

  final ApiClient _apiClient;

  @override
  Future<CatalogResponseDto> getCatalog({
    required int page,
    required int perPage,
    int? brandId,
    CatalogFilterSelection? filters,
  }) async {
    final response = await _apiClient.request(
      endpoint: ApiUrlsConstant.catalog,
      method: HttpMethodsEnum.get,
      queryParameters: buildCatalogQueryParameters(
        page: page,
        perPage: perPage,
        brandId: brandId,
        filters: filters,
      ),
    );
    return CatalogResponseDto.fromJson(response.data as Map<String, dynamic>);
  }
}
