part of 'profile_bloc.dart';

@freezed
sealed class ProfileState with _$ProfileState {
  const factory ProfileState.initial() = _Initial;
  const factory ProfileState.loading() = _Loading;
  const factory ProfileState.ready(
    Profile profile,
    ProfileCounts counts, {
    @Default(false) bool isBusy,
    String? message,
  }) = _Ready;
  const factory ProfileState.phoneCodeSent(
    Profile profile,
    ProfileCounts counts,
    String message, {
    @Default(false) bool isBusy,
  }) = _PhoneCodeSent;
  const factory ProfileState.phoneUpdated(
    Profile profile,
    ProfileCounts counts,
    String message,
  ) = _PhoneUpdated;
  const factory ProfileState.error(String message) = _Error;
}
