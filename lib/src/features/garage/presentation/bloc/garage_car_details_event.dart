part of 'garage_car_details_bloc.dart';

@freezed
sealed class GarageCarDetailsEvent with _$GarageCarDetailsEvent {
  const factory GarageCarDetailsEvent.loadCar(int id) = _LoadCar;
  const factory GarageCarDetailsEvent.loadServiceHistory() =
      _LoadServiceHistory;
  const factory GarageCarDetailsEvent.downloadServiceHistoryReport(
    String file,
  ) = _DownloadServiceHistoryReport;
  const factory GarageCarDetailsEvent.updateCar(GarageCarUpdateInput input) =
      _UpdateCar;
  const factory GarageCarDetailsEvent.deleteCar(int id) = _DeleteCar;
}
