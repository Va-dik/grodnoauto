import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/api_client/enum/http_method_enum.dart';
import 'package:grodno_sto/src/features/services/data/dto/services_response_dto.dart';

abstract interface class ServicesRemoteDataSource {
  Future<ServicesResponseDto> getServices();
}

final class ServicesRemoteDataSourceImpl implements ServicesRemoteDataSource {
  ServicesRemoteDataSourceImpl({required this.apiClient});

  final ApiClient apiClient;

  @override
  Future<ServicesResponseDto> getServices() async {
    final response = await apiClient.request(
      endpoint: ApiUrlsConstant.shops,
      method: HttpMethodsEnum.get,
    );
    return ServicesResponseDto.fromJson(response.data as Map<String, dynamic>);
  }
}
