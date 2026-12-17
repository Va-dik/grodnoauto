import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/site_pages/domain/entities/site_page.dart';
import 'package:grodno_sto/src/features/site_pages/domain/repositories/site_pages_repository.dart';

part 'site_pages_bloc.freezed.dart';
part 'site_pages_event.dart';
part 'site_pages_state.dart';

class SitePagesBloc extends Bloc<SitePagesEvent, SitePagesState> {
  SitePagesBloc({required this.repository})
    : super(const SitePagesState.initial()) {
    on<SitePagesEvent>((event, emit) async {
      switch (event) {
        case _LoadPages(:final showInServicesOnly):
          emit(const SitePagesState.loading());
          final result = await repository.getPages();
          result.when(
            success: (pages) => emit(
              SitePagesState.listLoaded(
                showInServicesOnly
                    ? pages.where((page) => page.showInServices).toList()
                    : pages,
              ),
            ),
            failure: (message) => emit(SitePagesState.error(message)),
          );
        case _LoadPage(:final slug):
          emit(const SitePagesState.loading());
          final result = await repository.getPage(slug: slug);
          result.when(
            success: (page) => emit(SitePagesState.pageLoaded(page)),
            failure: (message) => emit(SitePagesState.error(message)),
          );
      }
    });
  }

  final SitePagesRepository repository;
}
