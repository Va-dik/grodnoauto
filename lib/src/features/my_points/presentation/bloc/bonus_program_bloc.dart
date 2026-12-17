import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/my_points/domain/repositories/bonus_program_repository.dart';

part 'bonus_program_bloc.freezed.dart';
part 'bonus_program_event.dart';
part 'bonus_program_state.dart';

class BonusProgramBloc extends Bloc<BonusProgramEvent, BonusProgramState> {
  BonusProgramBloc({required this.repository})
    : super(const BonusProgramState.initial()) {
    on<BonusProgramEvent>((event, emit) async {
      switch (event) {
        case _Load():
          emit(const BonusProgramState.loading());
          final result = await repository.getBonusProgramText();
          result.when(
            success: (text) => emit(BonusProgramState.loaded(text)),
            failure: (message) => emit(BonusProgramState.error(message)),
          );
      }
    });
  }

  final BonusProgramRepository repository;
}
