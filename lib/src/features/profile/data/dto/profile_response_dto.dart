import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/features/profile/data/dto/profile_dto.dart';

part 'profile_response_dto.freezed.dart';
part 'profile_response_dto.g.dart';

@freezed
sealed class ProfileResponseDto with _$ProfileResponseDto {
  const factory ProfileResponseDto({bool? success, ProfileDataDto? data}) =
      _ProfileResponseDto;

  factory ProfileResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ProfileResponseDtoFromJson(json);
}

@freezed
sealed class ProfileDataDto with _$ProfileDataDto {
  const factory ProfileDataDto({ProfileDto? user, ProfileCountsDto? counts}) =
      _ProfileDataDto;

  factory ProfileDataDto.fromJson(Map<String, dynamic> json) =>
      _$ProfileDataDtoFromJson(json);
}

@freezed
sealed class ProfileActionResponseDto with _$ProfileActionResponseDto {
  const factory ProfileActionResponseDto({
    bool? success,
    String? message,
    ProfileActionDataDto? data,
  }) = _ProfileActionResponseDto;

  factory ProfileActionResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ProfileActionResponseDtoFromJson(json);
}

@freezed
sealed class ProfileActionDataDto with _$ProfileActionDataDto {
  const factory ProfileActionDataDto({
    String? url,
    String? field,
    Object? value,
  }) = _ProfileActionDataDto;

  factory ProfileActionDataDto.fromJson(Map<String, dynamic> json) =>
      _$ProfileActionDataDtoFromJson(json);
}
