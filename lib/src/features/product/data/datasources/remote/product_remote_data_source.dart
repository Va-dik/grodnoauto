import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/api_client/enum/http_method_enum.dart';
import 'package:grodno_sto/src/features/product/data/dto/product_details_response_dto.dart';

abstract interface class ProductRemoteDataSource {
  Future<ProductDetailsResponseDto> getProductBySlug(String slug);
}

final class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  ProductRemoteDataSourceImpl({required this._apiClient});

  final ApiClient _apiClient;

  @override
  Future<ProductDetailsResponseDto> getProductBySlug(String slug) async {
    final response = await _apiClient.request(
      endpoint: '${ApiUrlsConstant.product}${Uri.encodeComponent(slug)}',
      method: HttpMethodsEnum.get,
    );
    return ProductDetailsResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }
}
