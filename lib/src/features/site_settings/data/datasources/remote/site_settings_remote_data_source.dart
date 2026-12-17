import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/api_client/enum/http_method_enum.dart';
import 'package:grodno_sto/src/features/site_settings/data/dto/site_settings_response_dto.dart';

abstract interface class SiteSettingsRemoteDataSource {
  Future<SiteSettingsResponseDto> getSettings();
}

final class SiteSettingsRemoteDataSourceImpl
    implements SiteSettingsRemoteDataSource {
  SiteSettingsRemoteDataSourceImpl({required this.apiClient});

  final ApiClient apiClient;

  @override
  Future<SiteSettingsResponseDto> getSettings() async {
    final response = await apiClient.request(
      endpoint: ApiUrlsConstant.settings,
      method: HttpMethodsEnum.get,
    );
    return SiteSettingsResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }
}
