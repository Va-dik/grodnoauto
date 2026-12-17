import 'package:dio/dio.dart';
import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/api_client/enum/http_method_enum.dart';
import 'package:grodno_sto/src/features/profile/data/dto/change_profile_request_dto.dart';
import 'package:grodno_sto/src/features/profile/data/dto/phone_change_request_dto.dart';
import 'package:grodno_sto/src/features/profile/data/dto/profile_response_dto.dart';
import 'package:grodno_sto/src/features/profile/data/dto/update_consent_request_dto.dart';

abstract interface class ProfileRemoteDataSource {
  Future<ProfileResponseDto> getProfile();

  Future<ProfileActionResponseDto> updateConsent({
    required UpdateConsentRequestDto request,
  });

  Future<ProfileActionResponseDto> uploadAvatar({required String filePath});

  Future<ProfileActionResponseDto> changeProfile({
    required ChangeProfileRequestDto request,
  });

  Future<ProfileActionResponseDto> requestPhoneChange({required String phone});

  Future<ProfileActionResponseDto> verifyPhoneChange({required String code});

  Future<ProfileActionResponseDto> resendPhoneChangeCode();
}

final class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  ProfileRemoteDataSourceImpl({required this.apiClient});

  final ApiClient apiClient;

  @override
  Future<ProfileResponseDto> getProfile() async {
    final response = await apiClient.request(
      endpoint: ApiUrlsConstant.profile,
      method: HttpMethodsEnum.get,
      requiresAuth: true,
    );
    return ProfileResponseDto.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<ProfileActionResponseDto> updateConsent({
    required UpdateConsentRequestDto request,
  }) async {
    final response = await apiClient.request(
      endpoint: ApiUrlsConstant.profileConsent,
      method: HttpMethodsEnum.post,
      body: request.toJson(),
      requiresAuth: true,
    );
    return ProfileActionResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }

  @override
  Future<ProfileActionResponseDto> uploadAvatar({
    required String filePath,
  }) async {
    final response = await apiClient.request(
      endpoint: ApiUrlsConstant.profileAvatar,
      method: HttpMethodsEnum.post,
      body: FormData.fromMap({'image': await MultipartFile.fromFile(filePath)}),
      contentType: Headers.multipartFormDataContentType,
      requiresAuth: true,
    );
    return ProfileActionResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }

  @override
  Future<ProfileActionResponseDto> changeProfile({
    required ChangeProfileRequestDto request,
  }) async {
    final response = await apiClient.request(
      endpoint: ApiUrlsConstant.profileChange,
      method: HttpMethodsEnum.post,
      body: request.toJson(),
      requiresAuth: true,
    );
    return ProfileActionResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }

  @override
  Future<ProfileActionResponseDto> requestPhoneChange({
    required String phone,
  }) async {
    final response = await apiClient.request(
      endpoint: ApiUrlsConstant.profileChange,
      method: HttpMethodsEnum.post,
      body: PhoneChangeRequestDto(type: 'phone', phone: phone).toJson(),
      requiresAuth: true,
    );
    return ProfileActionResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }

  @override
  Future<ProfileActionResponseDto> verifyPhoneChange({
    required String code,
  }) async {
    final response = await apiClient.request(
      endpoint: ApiUrlsConstant.profileChangeVerify,
      method: HttpMethodsEnum.post,
      body: {'code': code},
      requiresAuth: true,
    );
    return ProfileActionResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }

  @override
  Future<ProfileActionResponseDto> resendPhoneChangeCode() async {
    final response = await apiClient.request(
      endpoint: ApiUrlsConstant.profileChangeResend,
      method: HttpMethodsEnum.post,
      requiresAuth: true,
    );
    return ProfileActionResponseDto.fromJson(
      response.data as Map<String, dynamic>,
    );
  }
}
