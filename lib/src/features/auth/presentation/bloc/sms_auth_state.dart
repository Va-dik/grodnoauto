part of 'sms_auth_bloc.dart';

@freezed
sealed class SmsAuthState with _$SmsAuthState {
  const factory SmsAuthState.unauthenticated() = _Unauthenticated;
  const factory SmsAuthState.guest() = _Guest;
  const factory SmsAuthState.registration() = _Registration;
  const factory SmsAuthState.loading() = _Loading;
  const factory SmsAuthState.codeSent({
    required String phone,
    required bool isRegistration,
  }) = _CodeSent;
  const factory SmsAuthState.authenticated({required UserEntity user}) =
      _Authenticated;
  const factory SmsAuthState.failure({
    required String message,
    @Default(false) bool isRegistration,
  }) = _Failure;
}
