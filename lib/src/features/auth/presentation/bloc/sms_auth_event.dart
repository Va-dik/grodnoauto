part of 'sms_auth_bloc.dart';

@freezed
sealed class SmsAuthEvent with _$SmsAuthEvent {
  const factory SmsAuthEvent.checkAuth() = _CheckAuth;

  const factory SmsAuthEvent.showLogin() = _ShowLogin;

  const factory SmsAuthEvent.showRegistration() = _ShowRegistration;

  const factory SmsAuthEvent.requestLoginCode({required String phone}) =
      _RequestLoginCode;

  const factory SmsAuthEvent.requestRegistrationCode({
    required RegisterRequestDto request,
  }) = _RequestRegistrationCode;

  const factory SmsAuthEvent.verifyLogin({
    required VerifyCodeRequestDto request,
  }) = _VerifyLogin;

  const factory SmsAuthEvent.verifyRegistration({
    required VerifyCodeRequestDto request,
  }) = _VerifyRegistration;

  const factory SmsAuthEvent.resendCode({
    required ResendCodeRequestDto request,
  }) = _ResendCode;

  const factory SmsAuthEvent.logout() = _Logout;
}