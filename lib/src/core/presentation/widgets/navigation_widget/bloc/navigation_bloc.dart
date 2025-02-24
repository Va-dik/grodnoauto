// freezed bloc
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/core/data/models/navigation_model/navigation_model.dart';

part 'navigation_bloc.freezed.dart';
part 'navigation_event.dart';
part 'navigation_state.dart';

class NavigationBloc extends Bloc<NavigationEvent, NavigationState> {
  NavigationBloc() : super(const NavigationState.initial()) {
    on<NavigationEvent>((event, emit) {
      event.when(
        changePage: (pageIndex) => emit(NavigationState.ready(
          navigation: NavigationModel(currentPage: pageIndex),
        )),
      );
    });
  }
}
