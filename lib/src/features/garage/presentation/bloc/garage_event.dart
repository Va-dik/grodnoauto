part of 'garage_bloc.dart';

@freezed
sealed class GarageEvent with _$GarageEvent {
  const factory GarageEvent.loadGarage() = _LoadGarage;
  const factory GarageEvent.addCar(String vin) = _AddCar;
}
