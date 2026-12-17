import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/catalog/data/datasources/remote/catalog_remote_datasource.dart';
import 'package:grodno_sto/src/features/catalog/data/dto/catalog_response_dto.dart';
import 'package:grodno_sto/src/features/catalog/data/repositories/catalog_repository_impl.dart';
import 'package:grodno_sto/src/features/catalog/domain/entities/catalog_filter_options.dart';

void main() {
  test(
    'skips catalog pages without products in the selected category',
    () async {
      final dataSource = _PagedCatalogDataSource();
      final repository = CatalogRepositoryImpl(remoteDataSource: dataSource);

      final result = await repository.getCatalog(
        page: 1,
        perPage: 2,
        categorySlug: 'avto-s-probegom',
      );

      result.when(
        success: (page) {
          expect(page.products.map((product) => product.name), ['Used car']);
          expect(page.products.single.categorySlug, 'avto-s-probegom');
          expect(page.currentPage, 2);
          expect(page.lastPage, 3);
        },
        failure: (message) => fail(message),
      );
      expect(dataSource.requestedPages, [1, 2]);
    },
  );

  test('searches product names across regular catalog pages', () async {
    final dataSource = _PagedCatalogDataSource();
    final repository = CatalogRepositoryImpl(remoteDataSource: dataSource);

    final result = await repository.getCatalog(
      page: 1,
      perPage: 11,
      search: ' USED ',
    );

    result.when(
      success: (page) {
        expect(page.products.map((product) => product.name), ['Used car']);
        expect(page.currentPage, 3);
        expect(page.lastPage, 3);
      },
      failure: (message) => fail(message),
    );
    expect(dataSource.requestedPages, [1, 2, 3]);
  });
}

class _PagedCatalogDataSource implements CatalogRemoteDataSource {
  final requestedPages = <int>[];

  @override
  Future<CatalogResponseDto> getCatalog({
    required int page,
    required int perPage,
    int? brandId,
    CatalogFilterSelection? filters,
  }) async {
    requestedPages.add(page);
    final products = switch (page) {
      1 => [
        _product(id: 1, name: 'New car', categorySlug: 'novye-avto'),
        _product(id: 2, name: 'Electric car', categorySlug: 'elektromobili'),
      ],
      2 => [
        _product(id: 3, name: 'Used car', categorySlug: 'avto-s-probegom'),
        _product(id: 4, name: 'New car 2', categorySlug: 'novye-avto'),
      ],
      _ => <Map<String, Object?>>[],
    };

    return CatalogResponseDto.fromJson({
      'success': true,
      'data': {
        'products': products,
        'pagination': {
          'current_page': page,
          'last_page': 3,
          'per_page': perPage,
          'total': 6,
        },
      },
    });
  }

  Map<String, Object?> _product({
    required int id,
    required String name,
    required String categorySlug,
  }) => {
    'id': id,
    'name': name,
    'slug': 'product-$id',
    'category': {'slug': categorySlug},
  };
}
