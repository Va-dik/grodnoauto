import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/garage/domain/entities/garage_car.dart';
import 'package:grodno_sto/src/features/garage/domain/repositories/garage_repository.dart';

part 'garage_event.dart';
part 'garage_state.dart';
part 'garage_bloc.freezed.dart';

class GarageBloc extends Bloc<GarageEvent, GarageState> {
  GarageBloc({required this.repository}) : super(const GarageState.initial()) {
    on<GarageEvent>((event, emit) async {
      switch (event) {
        case _LoadGarage():
          await _loadGarage(emit);
        case _AddCar(:final vin):
          emit(const GarageState.loading());
          final result = await repository.addCar(vin: vin);
          final failure = result.when(
            success: (_) => null,
            failure: (message) => message,
          );
          if (failure != null) {
            emit(GarageState.error(failure));
          } else {
            await _loadGarage(emit);
          }
      }
    });
  }

  final GarageRepository repository;

  Future<void> _loadGarage(Emitter<GarageState> emit) async {
    emit(const GarageState.loading());
    final result = await repository.getGarage();
    result.when(
      success: (cars) => emit(GarageState.loaded(cars)),
      failure: (message) => emit(GarageState.error(message)),
    );
  }
}
