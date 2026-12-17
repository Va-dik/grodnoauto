import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/profile/domain/entities/profile.dart';
import 'package:grodno_sto/src/features/profile/domain/entities/profile_change_input.dart';
import 'package:grodno_sto/src/features/profile/domain/entities/profile_consent.dart';
import 'package:grodno_sto/src/features/profile/domain/repositories/profile_repository.dart';

part 'profile_event.dart';
part 'profile_state.dart';
part 'profile_bloc.freezed.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc({required this.profileRepository})
    : super(const ProfileState.initial()) {
    on<ProfileEvent>((event, emit) async {
      await event.when(
        load: () => _load(emit),
        updateConsent: (consent, value) => _updateConsent(consent, value, emit),
        uploadAvatar: (path) => _uploadAvatar(path, emit),
        changeProfile: (input) => _changeProfile(input, emit),
        requestPhoneChange: (phone) => _requestPhoneChange(phone, emit),
        verifyPhoneChange: (code) => _verifyPhoneChange(code, emit),
        resendPhoneCode: () => _resendPhoneCode(emit),
      );
    });
  }

  final ProfileRepository profileRepository;

  Future<void> _load(Emitter<ProfileState> emit) async {
    emit(const ProfileState.loading());
    final result = await profileRepository.getProfile();
    result.when(
      success: (data) => emit(ProfileState.ready(data.profile, data.counts)),
      failure: (message) => emit(ProfileState.error(message)),
    );
  }

  Future<void> _updateConsent(
    ProfileConsent consent,
    bool value,
    Emitter<ProfileState> emit,
  ) async {
    final current = _currentProfile();
    if (current == null) return;
    emit(ProfileState.ready(current.profile, current.counts, isBusy: true));
    final result = await profileRepository.updateConsent(
      consent: consent,
      value: value,
    );
    result.when(
      success: (_) {
        final updated = switch (consent) {
          ProfileConsent.consent1 => current.profile.copyWith(consent1: value),
          ProfileConsent.consent2 => current.profile.copyWith(consent2: value),
          ProfileConsent.consent3 => current.profile.copyWith(consent3: value),
        };
        emit(
          ProfileState.ready(
            updated,
            current.counts,
            message: 'Согласие сохранено.',
          ),
        );
      },
      failure: (message) => emit(
        ProfileState.ready(current.profile, current.counts, message: message),
      ),
    );
  }

  Future<void> _uploadAvatar(
    String filePath,
    Emitter<ProfileState> emit,
  ) async {
    final current = _currentProfile();
    if (current == null) return;
    emit(ProfileState.ready(current.profile, current.counts, isBusy: true));
    final result = await profileRepository.uploadAvatar(filePath: filePath);
    result.when(
      success: (url) => emit(
        ProfileState.ready(
          current.profile.copyWith(imageUrl: url),
          current.counts,
          message: 'Фотография профиля обновлена.',
        ),
      ),
      failure: (message) => emit(
        ProfileState.ready(current.profile, current.counts, message: message),
      ),
    );
  }

  Future<void> _changeProfile(
    ProfileChangeInput input,
    Emitter<ProfileState> emit,
  ) async {
    final current = _currentProfile();
    if (current == null) return;
    emit(ProfileState.ready(current.profile, current.counts, isBusy: true));
    final changes = input.when(
      name: (firstName, lastName, middleName) => [
        if (firstName != current.profile.firstName ||
            lastName != current.profile.lastName)
          ProfileChangeInput.name(
            firstName: firstName,
            lastName: lastName,
            middleName: middleName,
          )
        else if (middleName != current.profile.middleName)
          ProfileChangeInput.middleName(middleName: middleName),
      ],
      middleName: (middleName) => middleName == current.profile.middleName
          ? <ProfileChangeInput>[]
          : [ProfileChangeInput.middleName(middleName: middleName)],
      email: (email) => email == current.profile.email
          ? <ProfileChangeInput>[]
          : [ProfileChangeInput.email(email: email)],
    );
    if (changes.isEmpty) {
      emit(
        ProfileState.ready(
          current.profile,
          current.counts,
          message: 'Данные профиля не изменились.',
        ),
      );
      return;
    }

    for (final change in changes) {
      final result = await profileRepository.changeProfile(input: change);
      final failure = result.when(
        success: (_) => null,
        failure: (message) => message,
      );
      if (failure != null) {
        emit(
          ProfileState.ready(current.profile, current.counts, message: failure),
        );
        return;
      }
    }

    final refreshed = await profileRepository.getProfile();
    refreshed.when(
      success: (data) => emit(
        ProfileState.ready(
          data.profile,
          data.counts,
          message: 'Данные профиля обновлены.',
        ),
      ),
      failure: (message) => emit(
        ProfileState.ready(current.profile, current.counts, message: message),
      ),
    );
  }

  Future<void> _requestPhoneChange(
    String phone,
    Emitter<ProfileState> emit,
  ) async {
    final current = _currentProfile();
    if (current == null) return;
    emit(ProfileState.ready(current.profile, current.counts, isBusy: true));
    final result = await profileRepository.requestPhoneChange(phone: phone);
    result.when(
      success: (message) => emit(
        ProfileState.phoneCodeSent(current.profile, current.counts, message),
      ),
      failure: (message) => emit(
        ProfileState.ready(current.profile, current.counts, message: message),
      ),
    );
  }

  Future<void> _verifyPhoneChange(
    String code,
    Emitter<ProfileState> emit,
  ) async {
    final current = _currentProfile();
    if (current == null) return;
    emit(
      ProfileState.phoneCodeSent(
        current.profile,
        current.counts,
        '',
        isBusy: true,
      ),
    );
    final result = await profileRepository.verifyPhoneChange(code: code);
    await result.when(
      success: (message) async {
        final refreshed = await profileRepository.getProfile();
        refreshed.when(
          success: (data) => emit(
            ProfileState.phoneUpdated(data.profile, data.counts, message),
          ),
          failure: (refreshMessage) => emit(
            ProfileState.phoneUpdated(
              current.profile,
              current.counts,
              '$message $refreshMessage',
            ),
          ),
        );
      },
      failure: (message) async => emit(
        ProfileState.phoneCodeSent(current.profile, current.counts, message),
      ),
    );
  }

  Future<void> _resendPhoneCode(Emitter<ProfileState> emit) async {
    final current = _currentProfile();
    if (current == null) return;
    emit(
      ProfileState.phoneCodeSent(
        current.profile,
        current.counts,
        '',
        isBusy: true,
      ),
    );
    final result = await profileRepository.resendPhoneChangeCode();
    result.when(
      success: (message) => emit(
        ProfileState.phoneCodeSent(current.profile, current.counts, message),
      ),
      failure: (message) => emit(
        ProfileState.phoneCodeSent(current.profile, current.counts, message),
      ),
    );
  }

  ({Profile profile, ProfileCounts counts})? _currentProfile() =>
      state.maybeWhen(
        ready: (profile, counts, _, _) => (profile: profile, counts: counts),
        phoneCodeSent: (profile, counts, _, _) =>
            (profile: profile, counts: counts),
        phoneUpdated: (profile, counts, _) =>
            (profile: profile, counts: counts),
        orElse: () => null,
      );
}
