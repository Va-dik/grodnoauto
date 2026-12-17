import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/features/catalog/data/datasources/remote/catalog_remote_datasource.dart';
import 'package:grodno_sto/src/features/catalog/domain/entities/catalog_filter_options.dart';

void main() {
  test('maps every selected filter to the catalog API query parameters', () {
    final query = buildCatalogQueryParameters(
      page: 2,
      perPage: 11,
      brandId: 130,
      filters: const CatalogFilterSelection(
        brandIds: [157, 130],
        shopIds: [62, 64],
        metkaIds: [10],
        attributeVariantIds: {
          'god-vypuska': [2019, 2022],
          'korobka-peredac': [5],
          'ignored': [],
        },
        minPrice: 10000,
        maxPrice: 90000,
        sort: 'price-asc',
      ),
    );

    expect(query, {
      'page': 2,
      'perPage': 11,
      'brandIds': '130,157',
      'shopId': '62,64',
      'metkaIds': '10',
      'min-price': 10000.0,
      'max-price': 90000.0,
      'sort': 'price-asc',
      'god-vypuskaIds': '2019,2022',
      'korobka-peredacIds': '5',
    });
  });

  test('omits unused filter parameters', () {
    expect(buildCatalogQueryParameters(page: 1, perPage: 11), {
      'page': 1,
      'perPage': 11,
    });
  });

  test('keeps all catalog filters in the query', () {
    final query = buildCatalogQueryParameters(
      page: 1,
      perPage: 11,
      filters: const CatalogFilterSelection(
        brandIds: [130],
        shopIds: [62],
        metkaIds: [10],
        attributeVariantIds: {
          'year': [2020, 2022],
        },
        minPrice: 10000,
        maxPrice: 90000,
        sort: 'price-asc',
      ),
    );

    expect(query, {
      'page': 1,
      'perPage': 11,
      'brandIds': '130',
      'shopId': '62',
      'metkaIds': '10',
      'min-price': 10000.0,
      'max-price': 90000.0,
      'sort': 'price-asc',
      'yearIds': '2020,2022',
    });
  });
}
