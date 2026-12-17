import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/garage/domain/entities/garage_car.dart';
import 'package:grodno_sto/src/features/garage/domain/entities/garage_car_update_input.dart';
import 'package:grodno_sto/src/features/garage/domain/entities/service_history_entry.dart';
import 'package:grodno_sto/src/features/garage/domain/repositories/garage_repository.dart';

part 'garage_car_details_event.dart';
part 'garage_car_details_state.dart';
part 'garage_car_details_bloc.freezed.dart';

class GarageCarDetailsBloc
    extends Bloc<GarageCarDetailsEvent, GarageCarDetailsState> {
  GarageCarDetailsBloc({required this.repository})
    : super(const GarageCarDetailsState.initial()) {
    on<GarageCarDetailsEvent>((event, emit) async {
      switch (event) {
        case _LoadCar(:final id):
          emit(const GarageCarDetailsState.loading());
          final result = await repository.getCar(id: id);
          await result.when(
            success: (car) async => _loadCarWithHistory(car, emit),
            failure: (message) async =>
                emit(GarageCarDetailsState.error(message)),
          );
        case _LoadServiceHistory():
          final car = state.maybeWhen(
            loaded: (car, _, _, _, _, _, _, _, _) => car,
            orElse: () => null,
          );
          if (car == null) break;
          emit(
            GarageCarDetailsState.loaded(car, isServiceHistoryLoading: true),
          );
          await _fetchServiceHistory(car, emit);
        case _DownloadServiceHistoryReport(:final file):
          final car = state.maybeWhen(
            loaded: (car, _, _, _, _, _, _, _, _) => car,
            orElse: () => null,
          );
          if (car == null || file.trim().isEmpty) break;
          final history = _serviceHistoryState();
          if (history.downloadingFile != null) break;

          emit(
            GarageCarDetailsState.loaded(
              car,
              serviceHistory: history.entries,
              isServiceHistoryLoading: history.isLoading,
              serviceHistoryError: history.error,
              downloadingServiceReport: file,
            ),
          );
          final result = await repository.downloadServiceHistoryReport(
            file: file,
            onProgress: (received, total) {
              if (emit.isDone) return;
              emit(
                GarageCarDetailsState.loaded(
                  car,
                  serviceHistory: history.entries,
                  isServiceHistoryLoading: history.isLoading,
                  serviceHistoryError: history.error,
                  downloadingServiceReport: file,
                  serviceReportDownloadProgress: total > 0
                      ? (received / total).clamp(0.0, 1.0)
                      : null,
                ),
              );
            },
          );
          result.when(
            success: (_) => emit(
              GarageCarDetailsState.loaded(
                car,
                message: 'Отчёт сохранён.',
                serviceHistory: history.entries,
                isServiceHistoryLoading: history.isLoading,
                serviceHistoryError: history.error,
              ),
            ),
            failure: (message) => emit(
              GarageCarDetailsState.loaded(
                car,
                message: message,
                serviceHistory: history.entries,
                isServiceHistoryLoading: history.isLoading,
                serviceHistoryError: history.error,
              ),
            ),
          );
        case _UpdateCar(:final input):
          final result = await repository.updateCar(input: input);
          await result.when(
            success: (_) async {
              final refreshed = await repository.getCar(id: input.id);
              await refreshed.when(
                success: (car) async => _loadCarWithHistory(
                  car,
                  emit,
                  message: 'Автомобиль обновлён.',
                ),
                failure: (message) async =>
                    emit(GarageCarDetailsState.error(message)),
              );
            },
            failure: (message) async {
              final car = state.maybeWhen(
                loaded: (car, _, _, _, _, _, _, _, _) => car,
                orElse: () => null,
              );
              if (car != null) {
                final history = _serviceHistoryState();
                emit(
                  GarageCarDetailsState.loaded(
                    car,
                    message: message,
                    serviceHistory: history.entries,
                    isServiceHistoryLoading: history.isLoading,
                    serviceHistoryError: history.error,
                    downloadingServiceReport: history.downloadingFile,
                    serviceReportDownloadProgress: history.downloadProgress,
                  ),
                );
              } else {
                emit(GarageCarDetailsState.error(message));
              }
            },
          );
        case _DeleteCar(:final id):
          final car = state.maybeWhen(
            loaded: (car, _, _, _, _, _, _, _, _) => car,
            orElse: () => null,
          );
          if (car == null) break;
          final history = _serviceHistoryState();
          emit(
            GarageCarDetailsState.loaded(
              car,
              isBusy: true,
              serviceHistory: history.entries,
              isServiceHistoryLoading: history.isLoading,
              serviceHistoryError: history.error,
              downloadingServiceReport: history.downloadingFile,
              serviceReportDownloadProgress: history.downloadProgress,
            ),
          );
          final result = await repository.deleteCar(id: id);
          result.when(
            success: (_) => emit(
              GarageCarDetailsState.loaded(
                car,
                isDeleted: true,
                message: 'Автомобиль удалён.',
                serviceHistory: history.entries,
                isServiceHistoryLoading: history.isLoading,
                serviceHistoryError: history.error,
                downloadingServiceReport: history.downloadingFile,
                serviceReportDownloadProgress: history.downloadProgress,
              ),
            ),
            failure: (message) => emit(
              GarageCarDetailsState.loaded(
                car,
                message: message,
                serviceHistory: history.entries,
                isServiceHistoryLoading: history.isLoading,
                serviceHistoryError: history.error,
                downloadingServiceReport: history.downloadingFile,
                serviceReportDownloadProgress: history.downloadProgress,
              ),
            ),
          );
      }
    });
  }

  final GarageRepository repository;

  Future<void> _loadCarWithHistory(
    GarageCar car,
    Emitter<GarageCarDetailsState> emit, {
    String? message,
  }) async {
    final hasVin = car.vin?.trim().isNotEmpty == true;
    emit(
      GarageCarDetailsState.loaded(
        car,
        message: message,
        isServiceHistoryLoading: hasVin,
      ),
    );
    if (hasVin) await _fetchServiceHistory(car, emit);
  }

  Future<void> _fetchServiceHistory(
    GarageCar car,
    Emitter<GarageCarDetailsState> emit,
  ) async {
    final vin = car.vin?.trim();
    if (vin == null || vin.isEmpty) return;

    final result = await repository.getServiceHistory(vin: vin);
    result.when(
      success: (entries) =>
          emit(GarageCarDetailsState.loaded(car, serviceHistory: entries)),
      failure: (message) =>
          emit(GarageCarDetailsState.loaded(car, serviceHistoryError: message)),
    );
  }

  ({
    List<ServiceHistoryEntry> entries,
    bool isLoading,
    String? error,
    String? downloadingFile,
    double? downloadProgress,
  })
  _serviceHistoryState() => state.maybeWhen(
    loaded: (_, _, _, _, entries, isLoading, error, downloadingFile, progress) =>
        (
          entries: entries,
          isLoading: isLoading,
          error: error,
          downloadingFile: downloadingFile,
          downloadProgress: progress,
        ),
    orElse: () => (
      entries: const <ServiceHistoryEntry>[],
      isLoading: false,
      error: null,
      downloadingFile: null,
      downloadProgress: null,
    ),
  );
}
