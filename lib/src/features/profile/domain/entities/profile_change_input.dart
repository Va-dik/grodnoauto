import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_change_input.freezed.dart';

@freezed
sealed class ProfileChangeInput with _$ProfileChangeInput {
  const factory ProfileChangeInput.name({
    required String firstName,
    required String lastName,
    String? middleName,
  }) = _NameChange;

  const factory ProfileChangeInput.middleName({String? middleName}) =
      _MiddleNameChange;

  const factory ProfileChangeInput.email({required String email}) =
      _EmailChange;
}
