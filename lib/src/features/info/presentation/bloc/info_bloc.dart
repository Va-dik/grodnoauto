import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/info/domain/entities/info_item.dart';
import 'package:grodno_sto/src/features/info/domain/repositories/info_repository.dart';

part 'info_bloc.freezed.dart';
part 'info_event.dart';
part 'info_state.dart';

class InfoBloc extends Bloc<InfoEvent, InfoState> {
  InfoBloc({required this.repository}) : super(const InfoState.initial()) {
    on<InfoEvent>((event, emit) async {
      switch (event) {
        case _LoadInfo():
          emit(const InfoState.loading());
          final result = await repository.getInfo();
          result.when(
            success: (items) => emit(InfoState.listLoaded(items)),
            failure: (message) => emit(InfoState.error(message)),
          );
        case _LoadInfoItem(:final slug):
          emit(const InfoState.loading());
          final result = await repository.getInfoItem(slug: slug);
          result.when(
            success: (item) => emit(InfoState.itemLoaded(item)),
            failure: (message) => emit(InfoState.error(message)),
          );
      }
    });
  }

  final InfoRepository repository;
}
