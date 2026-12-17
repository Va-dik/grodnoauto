import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/garage/domain/entities/garage_car.dart';
import 'package:grodno_sto/src/features/garage/domain/entities/garage_car_update_input.dart';
import 'package:grodno_sto/src/features/garage/domain/entities/service_history_entry.dart';
import 'package:grodno_sto/src/features/garage/domain/repositories/garage_repository.dart';
import 'package:grodno_sto/src/features/garage/presentation/bloc/garage_car_details_bloc.dart';

void main() {
  test('loads service history through the car details bloc', () async {
    const entry = ServiceHistoryEntry(
      date: '2025-02-13',
      serviceCenter: 'Сервисный центр HAVAL',
      title: 'Замена масла',
      file: 'report.xls',
      cost: '125,50',
    );
    final repository = _FakeGarageRepository(
      historyResult: const Result.success(data: [entry]),
    );
    final bloc = GarageCarDetailsBloc(repository: repository);
    final loadedState = bloc.stream.firstWhere(
      (state) => state.maybeWhen(
        loaded: (_, _, _, _, _, isLoading, error, _, _) =>
            !isLoading && error == null,
        orElse: () => false,
      ),
    );

    bloc.add(const GarageCarDetailsEvent.loadCar(7));
    final state = await loadedState;

    expect(repository.requestedVin, 'VIN-123');
    expect(
      state.maybeWhen(
        loaded: (_, _, _, _, entries, _, _, _, _) => entries,
        orElse: () => <ServiceHistoryEntry>[],
      ),
      [entry],
    );
    await bloc.close();
  });

  test('keeps car details loaded when service history fails', () async {
    final repository = _FakeGarageRepository(
      historyResult: const Result.failure(message: 'История недоступна'),
    );
    final bloc = GarageCarDetailsBloc(repository: repository);
    final loadedState = bloc.stream.firstWhere(
      (state) => state.maybeWhen(
        loaded: (_, _, _, _, _, isLoading, error, _, _) =>
            !isLoading && error != null,
        orElse: () => false,
      ),
    );

    bloc.add(const GarageCarDetailsEvent.loadCar(7));
    final state = await loadedState;

    expect(
      state.maybeWhen(
        loaded: (car, _, _, _, _, _, error, _, _) =>
            (id: car.id, historyError: error),
        orElse: () => (id: -1, historyError: null),
      ),
      (id: 7, historyError: 'История недоступна'),
    );
    await bloc.close();
  });

  test('exposes report download progress in the bloc state', () async {
    const entry = ServiceHistoryEntry(
      date: '2025-02-13',
      serviceCenter: 'Сервисный центр HAVAL',
      title: 'Замена масла',
      file: 'report.xls',
      cost: '125,50',
    );
    final repository = _FakeGarageRepository(
      historyResult: const Result.success(data: [entry]),
      downloadCompleter: Completer<Result<bool>>(),
    );
    final bloc = GarageCarDetailsBloc(repository: repository);
    final historyLoaded = bloc.stream.firstWhere(
      (state) => state.maybeWhen(
        loaded: (_, _, _, _, _, isLoading, _, _, _) => !isLoading,
        orElse: () => false,
      ),
    );
    bloc.add(const GarageCarDetailsEvent.loadCar(7));
    await historyLoaded;

    final progressState = bloc.stream.firstWhere(
      (state) => state.maybeWhen(
        loaded: (_, _, _, _, _, _, _, file, progress) =>
            file == 'report.xls' && progress == 0.5,
        orElse: () => false,
      ),
    );
    bloc.add(
      const GarageCarDetailsEvent.downloadServiceHistoryReport('report.xls'),
    );
    final state = await progressState;

    expect(
      state.maybeWhen(
        loaded: (_, _, _, _, _, _, _, file, progress) =>
            (file: file, progress: progress),
        orElse: () => (file: null, progress: null),
      ),
      (file: 'report.xls', progress: 0.5),
    );

    repository.downloadCompleter!.complete(const Result.success(data: true));
    await bloc.close();
  });
}

class _FakeGarageRepository implements GarageRepository {
  _FakeGarageRepository({
    required this.historyResult,
    this.downloadCompleter,
  });

  final Result<List<ServiceHistoryEntry>> historyResult;
  final Completer<Result<bool>>? downloadCompleter;
  String? requestedVin;

  @override
  Future<Result<GarageCar>> getCar({required int id}) async => Result.success(
    data: GarageCar(id: id, vin: 'VIN-123'),
  );

  @override
  Future<Result<List<ServiceHistoryEntry>>> getServiceHistory({
    required String vin,
  }) async {
    requestedVin = vin;
    return historyResult;
  }

  @override
  Future<Result<bool>> downloadServiceHistoryReport({
    required String file,
    required void Function(int received, int total) onProgress,
  }) async {
    onProgress(5, 10);
    return downloadCompleter?.future ?? const Result.success(data: true);
  }

  @override
  Future<Result<List<GarageCar>>> getGarage() async =>
      const Result.success(data: []);

  @override
  Future<Result<bool>> addCar({required String vin}) async =>
      const Result.success(data: true);

  @override
  Future<Result<bool>> updateCar({required GarageCarUpdateInput input}) async =>
      const Result.success(data: true);

  @override
  Future<Result<bool>> deleteCar({required int id}) async =>
      const Result.success(data: true);
}
