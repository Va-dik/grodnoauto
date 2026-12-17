import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/catalog/domain/entities/catalog_filter_options.dart';
import 'package:grodno_sto/src/features/catalog/domain/entities/catalog_page_result.dart';
import 'package:grodno_sto/src/features/catalog/domain/repositories/catalog_repository.dart';

part 'catalog_event.dart';
part 'catalog_state.dart';
part 'catalog_bloc.freezed.dart';

class CatalogBloc extends Bloc<CatalogEvent, CatalogState> {
  CatalogBloc({
    required this._catalogRepository,
    this.brandId,
    this.categorySlug,
    CatalogFilterSelection? initialFilters,
  }) : super(const CatalogState.initial()) {
    filterSelection =
        initialFilters ??
        CatalogFilterSelection(brandIds: [if (brandId != null) brandId!]);
    on<CatalogEvent>((event, emit) async {
      await event.when(
        loadCatalog: () => _loadCatalog(emit),
        loadMore: () => _loadMore(emit),
        refresh: () => _loadCatalog(emit),
        search: (query) => _search(query, emit),
        applyFilters: (filters) => _applyFilters(filters, emit),
      );
    });
  }

  final CatalogRepository _catalogRepository;
  final int? brandId;
  final String? categorySlug;
  late CatalogFilterSelection filterSelection;
  String searchQuery = '';
  int _catalogRequestId = 0;

  Future<void> _loadCatalog(Emitter<CatalogState> emit) async {
    final requestId = ++_catalogRequestId;
    emit(const CatalogState.loading());
    final result = await _catalogRepository.getCatalog(
      page: 1,
      perPage: 11,
      brandId: brandId,
      categorySlug: categorySlug,
      filters: filterSelection,
      search: searchQuery,
    );
    if (requestId != _catalogRequestId) return;
    result.when(
      success: (page) => emit(CatalogState.ready(page)),
      failure: (message) => emit(CatalogState.error(message)),
    );
  }

  Future<void> _loadMore(Emitter<CatalogState> emit) async {
    final currentState = state.mapOrNull(ready: (value) => value);
    if (currentState == null ||
        currentState.isLoadingMore ||
        currentState.page.currentPage >= currentState.page.lastPage) {
      return;
    }

    final requestId = _catalogRequestId;
    final currentPage = currentState.page;
    emit(CatalogState.ready(currentPage, isLoadingMore: true));
    final result = await _catalogRepository.getCatalog(
      page: currentPage.currentPage + 1,
      perPage: 11,
      brandId: brandId,
      categorySlug: categorySlug,
      filters: filterSelection,
      search: searchQuery,
    );
    if (requestId != _catalogRequestId) return;
    result.when(
      success: (nextPage) => emit(
        CatalogState.ready(
          CatalogPageResult(
            products: [...currentPage.products, ...nextPage.products],
            currentPage: nextPage.currentPage,
            lastPage: nextPage.lastPage,
            filterOptions: nextPage.filterOptions ?? currentPage.filterOptions,
          ),
        ),
      ),
      failure: (message) =>
          emit(CatalogState.ready(currentPage, errorMessage: message)),
    );
  }

  Future<void> _applyFilters(
    CatalogFilterSelection filters,
    Emitter<CatalogState> emit,
  ) async {
    filterSelection = filters;
    await _loadCatalog(emit);
  }

  Future<void> _search(String query, Emitter<CatalogState> emit) async {
    final normalizedQuery = query.trim();
    if (normalizedQuery == searchQuery) return;
    searchQuery = normalizedQuery;
    await _loadCatalog(emit);
  }
}
