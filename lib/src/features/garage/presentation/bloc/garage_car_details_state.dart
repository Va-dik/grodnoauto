part of 'garage_car_details_bloc.dart';

@freezed
sealed class GarageCarDetailsState with _$GarageCarDetailsState {
  const factory GarageCarDetailsState.initial() = _Initial;
  const factory GarageCarDetailsState.loading() = _Loading;
  const factory GarageCarDetailsState.error(String message) = _Error;
  const factory GarageCarDetailsState.loaded(
    GarageCar car, {
    String? message,
    @Default(false) bool isBusy,
    @Default(false) bool isDeleted,
    @Default([]) List<ServiceHistoryEntry> serviceHistory,
    @Default(false) bool isServiceHistoryLoading,
    String? serviceHistoryError,
    String? downloadingServiceReport,
    double? serviceReportDownloadProgress,
  }) = _Loaded;
}
