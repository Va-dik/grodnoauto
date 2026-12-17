import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/catalog/data/datasources/remote/catalog_remote_datasource.dart';
import 'package:grodno_sto/src/features/catalog/data/dto/catalog_response_dto.dart';
import 'package:grodno_sto/src/features/catalog/data/repositories/catalog_repository_impl.dart';
import 'package:grodno_sto/src/features/catalog/domain/entities/catalog_filter_options.dart';

void main() {
  test(
    'maps brands, shops, tags and filterable attributes from the API',
    () async {
      final repository = CatalogRepositoryImpl(
        remoteDataSource: _CatalogFilterDataSource(),
      );

      final result = await repository.getCatalog(page: 1, perPage: 11);

      result.when(
        success: (page) {
          final options = page.filterOptions!;
          expect(options.brands.single.name, 'JAC');
          expect(options.shops.single.name, 'Автосалон JAC');
          expect(options.metkas.single.name, 'Цена снижена');
          expect(options.attributes, hasLength(1));
          expect(options.attributes.single.name, 'Модель');
          expect(options.attributes.single.slug, 'model');
          expect(options.attributes.single.variants.single.id, 777);
        },
        failure: (message) => fail(message),
      );
    },
  );
}

class _CatalogFilterDataSource implements CatalogRemoteDataSource {
  @override
  Future<CatalogResponseDto> getCatalog({
    required int page,
    required int perPage,
    int? brandId,
    CatalogFilterSelection? filters,
  }) async => CatalogResponseDto.fromJson({
    'success': true,
    'data': {
      'products': [],
      'pagination': {'current_page': 1, 'last_page': 1, 'total': 0},
      'filters': {
        'brands': [
          {'id': 130, 'name': 'JAC'},
        ],
        'shops': [
          {'id': 62, 'name': 'Автосалон JAC'},
        ],
        'metkas': [
          {'id': 10, 'name': 'Цена снижена'},
        ],
        'filterAttributeVariant': {
          '0': {
            'id': 22,
            'name': 'Модель',
            'slug': 'model',
            'filter': 1,
            'variants': [
              {'id': 777, 'name': 'JAC T8 PRO'},
            ],
          },
          '1': {
            'id': 23,
            'name': 'Не фильтруемый параметр',
            'slug': 'ignored',
            'filter': 0,
            'variants': [
              {'id': 901, 'name': 'Игнорируется'},
            ],
          },
        },
      },
    },
  });
}
