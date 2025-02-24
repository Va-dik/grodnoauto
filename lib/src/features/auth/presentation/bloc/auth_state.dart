part of 'auth_bloc.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.signIn() = _SignInState;
  const factory AuthState.signUp() = _SignUpState;
  const factory AuthState.resetPassword() = _ResetPasswordState;
  const factory AuthState.emailVerification({required String email}) =
      _EmailVerificationState;
  const factory AuthState.loading() = _LoadingState;
  const factory AuthState.showDialog({
    required MessageDialogModel messageDialog,
    AuthState? previousState,
  }) = _ShowDialogState;
  const factory AuthState.authorized({required UserModel user}) =
      _AuthorizedState;
}
