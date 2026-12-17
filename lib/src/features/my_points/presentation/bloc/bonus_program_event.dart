part of 'bonus_program_bloc.dart';

@freezed
sealed class BonusProgramEvent with _$BonusProgramEvent {
  const factory BonusProgramEvent.load() = _Load;
}
