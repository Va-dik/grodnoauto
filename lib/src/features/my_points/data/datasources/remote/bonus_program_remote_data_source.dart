import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/api_client/enum/http_method_enum.dart';
import 'package:grodno_sto/src/features/my_points/data/dto/bonus_program_text_dto.dart';

abstract interface class BonusProgramRemoteDataSource {
  Future<BonusProgramTextResponseDto> getBonusProgramText();
}

final class BonusProgramRemoteDataSourceImpl
    implements BonusProgramRemoteDataSource {
  BonusProgramRemoteDataSourceImpl({required this.apiClient});

  final ApiClient apiClient;

  @override
  Future<BonusProgramTextResponseDto> getBonusProgramText() async {
    final response = await apiClient.request(
      endpoint: ApiUrlsConstant.profileBonusText,
      method: HttpMethodsEnum.get,
      requiresAuth: true,
    );
    return BonusProgramTextResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }
}
