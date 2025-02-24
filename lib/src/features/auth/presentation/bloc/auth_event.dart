part of 'auth_bloc.dart';

@freezed
class AuthEvent with _$AuthEvent {
  const factory AuthEvent.checkAuth() = _CheckAuthEvent;

  const factory AuthEvent.signInSubmit({required SignInModel signInModel}) =
      _SignInSubmitEvent;

  const factory AuthEvent.signUpSubmit({required SignUpModel signUpModel}) =
      _SignUpSubmitEvent;

  const factory AuthEvent.resetPasswordSubmit({required String email}) =
      _ResetPasswordSubmitEvent;

  const factory AuthEvent.verifyEmailSubmit({required String code}) =
      _VerifyEmailSubmitEvent;

  const factory AuthEvent.stateSwitcher({required AuthState pageState}) =
      _StateSwitcherEvent;

  const factory AuthEvent.showDialog({
    required MessageDialogModel messageDialog,
  }) = _ShowDialogEvent;

  const factory AuthEvent.signOut() = _SignOutEvent;

  const factory AuthEvent.resendVerificationCode() =
      _ResendVerificationCodeEvent;
}
