part of 'bonus_program_bloc.dart';

@freezed
sealed class BonusProgramState with _$BonusProgramState {
  const factory BonusProgramState.initial() = _Initial;
  const factory BonusProgramState.loading() = _Loading;
  const factory BonusProgramState.error(String message) = _Error;
  const factory BonusProgramState.loaded(String html) = _Loaded;
}
