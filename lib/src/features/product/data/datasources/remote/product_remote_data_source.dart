import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/api_client/enum/http_method_enum.dart';
import 'package:grodno_sto/src/features/product/data/dto/product_details_response_dto.dart';

/// Ответ карточки товара и флаг доступности тест-драйва
/// (`test_drive_available` в ответе сайта).
typedef ProductDetailsResponse = ({
  ProductDetailsResponseDto dto,
  bool testDriveAvailable,
});

abstract interface class ProductRemoteDataSource {
  Future<ProductDetailsResponse> getProductBySlug(String slug);
}

final class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  ProductRemoteDataSourceImpl({required this._apiClient});

  final ApiClient _apiClient;

  @override
  Future<ProductDetailsResponse> getProductBySlug(String slug) async {
    final response = await _apiClient.request(
      endpoint: '${ApiUrlsConstant.product}${Uri.encodeComponent(slug)}',
      method: HttpMethodsEnum.get,
    );
    final json = response.data as Map<String, dynamic>;
    final data = json['data'];
    final product = data is Map<String, dynamic> ? data['product'] : null;
    final flag = product is Map<String, dynamic>
        ? product['test_drive_available']
        : null;
    return (
      dto: ProductDetailsResponseDto.fromJson(json),
      testDriveAvailable:
          flag == true || flag == 1 || flag == '1' || flag == 'true',
    );
  }
}
