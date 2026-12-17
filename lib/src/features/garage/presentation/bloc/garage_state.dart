part of 'garage_bloc.dart';

@freezed
sealed class GarageState with _$GarageState {
  const factory GarageState.initial() = _Initial;
  const factory GarageState.loading() = _Loading;
  const factory GarageState.error(String message) = _Error;
  const factory GarageState.loaded(List<GarageCar> cars) = _Loaded;
}
