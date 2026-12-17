import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/api_client/enum/http_method_enum.dart';
import 'package:grodno_sto/src/features/site_pages/data/dto/site_page_dto.dart';

abstract interface class SitePagesRemoteDataSource {
  Future<SitePagesResponseDto> getPages();

  Future<SitePageDetailResponseDto> getPage({required String slug});
}

final class SitePagesRemoteDataSourceImpl implements SitePagesRemoteDataSource {
  SitePagesRemoteDataSourceImpl({required this.apiClient});

  final ApiClient apiClient;

  @override
  Future<SitePagesResponseDto> getPages() async {
    final response = await apiClient.request(
      endpoint: ApiUrlsConstant.pages,
      method: HttpMethodsEnum.get,
    );
    return SitePagesResponseDto.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<SitePageDetailResponseDto> getPage({required String slug}) async {
    final response = await apiClient.request(
      endpoint: '${ApiUrlsConstant.page}${Uri.encodeComponent(slug)}',
      method: HttpMethodsEnum.get,
    );
    return SitePageDetailResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }
}
