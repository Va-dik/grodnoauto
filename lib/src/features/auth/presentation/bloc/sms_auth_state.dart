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
    // Телефон задан, когда ошибка случилась уже на экране ввода кода
    // (неверный код, повторная отправка): UI остаётся на этом экране,
    // а не возвращается к вводу номера.
    String? phone,
  }) = _Failure;
}
