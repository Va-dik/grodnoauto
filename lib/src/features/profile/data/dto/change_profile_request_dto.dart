import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/features/profile/domain/entities/profile_change_input.dart';

part 'change_profile_request_dto.freezed.dart';
part 'change_profile_request_dto.g.dart';

@freezed
sealed class ChangeProfileRequestDto with _$ChangeProfileRequestDto {
  const factory ChangeProfileRequestDto({
    required String type,
    @JsonKey(includeIfNull: false) String? name,
    @JsonKey(name: 'first_name', includeIfNull: false) String? firstName,
    @JsonKey(name: 'middle_name', includeIfNull: false) String? middleName,
    @JsonKey(includeIfNull: false) String? email,
  }) = _ChangeProfileRequestDto;

  factory ChangeProfileRequestDto.fromJson(Map<String, dynamic> json) =>
      _$ChangeProfileRequestDtoFromJson(json);
}

extension ProfileChangeInputMapper on ProfileChangeInput {
  ChangeProfileRequestDto toDto() => when(
    name: (firstName, lastName, middleName) => ChangeProfileRequestDto(
      type: 'yes',
      name: firstName,
      firstName: lastName,
      middleName: middleName,
    ),
    middleName: (middleName) =>
        ChangeProfileRequestDto(type: 'no', middleName: middleName),
    email: (email) => ChangeProfileRequestDto(type: 'email', email: email),
  );
}
