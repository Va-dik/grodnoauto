import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/api_client/enum/http_method_enum.dart';
import 'package:grodno_sto/src/features/info/data/dto/info_response_dto.dart';

abstract interface class InfoRemoteDataSource {
  Future<InfoListResponseDto> getInfo();

  Future<InfoDetailResponseDto> getInfoItem({required String slug});
}

final class InfoRemoteDataSourceImpl implements InfoRemoteDataSource {
  InfoRemoteDataSourceImpl({required this.apiClient});

  final ApiClient apiClient;

  @override
  Future<InfoListResponseDto> getInfo() async {
    final response = await apiClient.request(
      endpoint: ApiUrlsConstant.info,
      method: HttpMethodsEnum.get,
    );
    return InfoListResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }

  @override
  Future<InfoDetailResponseDto> getInfoItem({required String slug}) async {
    final response = await apiClient.request(
      endpoint: '${ApiUrlsConstant.info}/${Uri.encodeComponent(slug)}',
      method: HttpMethodsEnum.get,
    );
    return InfoDetailResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }
}
