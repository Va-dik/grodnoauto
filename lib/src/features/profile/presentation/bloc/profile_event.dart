part of 'profile_bloc.dart';

@freezed
sealed class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.load() = _Load;
  const factory ProfileEvent.updateConsent(ProfileConsent consent, bool value) =
      _UpdateConsent;
  const factory ProfileEvent.uploadAvatar(String filePath) = _UploadAvatar;
  const factory ProfileEvent.changeProfile(ProfileChangeInput input) =
      _ChangeProfile;
  const factory ProfileEvent.requestPhoneChange(String phone) =
      _RequestPhoneChange;
  const factory ProfileEvent.verifyPhoneChange(String code) =
      _VerifyPhoneChange;
  const factory ProfileEvent.resendPhoneCode() = _ResendPhoneCode;
}
