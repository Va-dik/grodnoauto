import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/core/data/models/service_center/service_center_model.dart';
import 'package:grodno_sto/src/features/services/domain/repositories/services_repository.dart';

part 'services_bloc.freezed.dart';

@freezed
sealed class ServicesEvent with _$ServicesEvent {
  const factory ServicesEvent.load() = _ServicesLoad;
}

@freezed
sealed class ServicesState with _$ServicesState {
  const factory ServicesState.initial() = _ServicesInitial;
  const factory ServicesState.loading() = _ServicesLoading;
  const factory ServicesState.ready(List<ServiceCenterModel> services) =
      _ServicesReady;
  const factory ServicesState.error(String message) = _ServicesError;
}

class ServicesBloc extends Bloc<ServicesEvent, ServicesState> {
  ServicesBloc({required this.repository})
    : super(const ServicesState.initial()) {
    on<ServicesEvent>((event, emit) async {
      switch (event) {
        case _ServicesLoad():
          emit(const ServicesState.loading());
          final result = await repository.getServices();
          result.when(
            success: (services) => emit(ServicesState.ready(services)),
            failure: (message) => emit(ServicesState.error(message)),
          );
      }
    });
  }

  final ServicesRepository repository;
}
