import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/site_settings/domain/entities/site_settings.dart';
import 'package:grodno_sto/src/features/site_settings/domain/repositories/site_settings_repository.dart';

part 'site_settings_bloc.freezed.dart';

@freezed
sealed class SiteSettingsEvent with _$SiteSettingsEvent {
  const factory SiteSettingsEvent.load() = _SiteSettingsLoad;
}

@freezed
sealed class SiteSettingsState with _$SiteSettingsState {
  const factory SiteSettingsState.initial() = _Initial;
  const factory SiteSettingsState.loading() = _Loading;
  const factory SiteSettingsState.loaded(SiteSettings settings) = _Loaded;
  const factory SiteSettingsState.error(String message) = _Error;
}

class SiteSettingsBloc extends Bloc<SiteSettingsEvent, SiteSettingsState> {
  SiteSettingsBloc({required this.repository})
    : super(const SiteSettingsState.initial()) {
    on<SiteSettingsEvent>((event, emit) async {
      switch (event) {
        case _SiteSettingsLoad():
          emit(const SiteSettingsState.loading());
          final result = await repository.getSettings();
          result.when(
            success: (settings) => emit(SiteSettingsState.loaded(settings)),
            failure: (message) => emit(SiteSettingsState.error(message)),
          );
      }
    });
  }

  final SiteSettingsRepository repository;
}
