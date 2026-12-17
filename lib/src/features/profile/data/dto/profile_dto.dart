import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/features/profile/domain/entities/profile.dart';

part 'profile_dto.freezed.dart';
part 'profile_dto.g.dart';

bool _asBool(Object? value) =>
    value == true || value == 1 || value == '1' || value == 'true';

@freezed
sealed class ProfileDto with _$ProfileDto {
  const factory ProfileDto({
    required int id,
    @JsonKey(name: 'name') String? firstName,
    @JsonKey(name: 'first_name') String? lastName,
    @JsonKey(name: 'middle_name') String? middleName,
    String? phone,
    String? email,
    String? image,
    @JsonKey(fromJson: _asBool) @Default(false) bool consent1,
    @JsonKey(fromJson: _asBool) @Default(false) bool consent2,
    @JsonKey(fromJson: _asBool) @Default(false) bool consent3,
  }) = _ProfileDto;

  factory ProfileDto.fromJson(Map<String, dynamic> json) =>
      _$ProfileDtoFromJson(json);
}

@freezed
sealed class ProfileCountsDto with _$ProfileCountsDto {
  const factory ProfileCountsDto({
    @Default(0) int wishlist,
    @Default(0) int tickets,
    @Default(0) int cars,
  }) = _ProfileCountsDto;

  factory ProfileCountsDto.fromJson(Map<String, dynamic> json) =>
      _$ProfileCountsDtoFromJson(json);
}

extension ProfileDtoMapper on ProfileDto {
  Profile toEntity() => Profile(
    id: id,
    firstName: firstName,
    lastName: lastName,
    middleName: middleName,
    phone: phone,
    email: email,
    imageUrl: image,
    consent1: consent1,
    consent2: consent2,
    consent3: consent3,
  );
}

extension ProfileCountsDtoMapper on ProfileCountsDto {
  ProfileCounts toEntity() =>
      ProfileCounts(wishlist: wishlist, tickets: tickets, cars: cars);
}
