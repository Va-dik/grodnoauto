import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/core/data/models/result_model/result.dart';
import 'package:grodno_sto/src/features/catalog/data/datasources/remote/catalog_remote_datasource.dart';
import 'package:grodno_sto/src/features/catalog/data/dto/catalog_response_dto.dart';
import 'package:grodno_sto/src/features/catalog/data/repositories/catalog_repository_impl.dart';
import 'package:grodno_sto/src/features/catalog/domain/entities/catalog_filter_options.dart';

void main() {
  test('loads ordered brand cards with counts and product images', () async {
    final dataSource = _FakeCatalogRemoteDataSource();
    final repository = CatalogRepositoryImpl(remoteDataSource: dataSource);

    final result = await repository.getBrandHighlights();

    result.when(
      success: (brands) {
        expect(brands.map((brand) => brand.name), ['JAC', 'Bestune', 'BYD']);
        expect(brands.map((brand) => brand.modelsAmount), [8, 3, 12]);
        expect(brands.map((brand) => brand.imageUrl), [
          'jac-car.jpg',
          'bestune-car.jpg',
          'byd-car.jpg',
        ]);
      },
      failure: (message) => fail(message),
    );
    expect(dataSource.requestedBrandIds, [null, 6, 5, 4]);
  });
}

class _FakeCatalogRemoteDataSource implements CatalogRemoteDataSource {
  final requestedBrandIds = <int?>[];

  @override
  Future<CatalogResponseDto> getCatalog({
    required int page,
    required int perPage,
    int? brandId,
    CatalogFilterSelection? filters,
  }) async {
    requestedBrandIds.add(brandId);
    if (brandId == null) {
      return CatalogResponseDto.fromJson({
        'success': true,
        'data': {
          'filters': {
            'brands': [
              {'id': 6, 'name': 'BYD', 'image': 'byd-brand.jpg'},
              {'id': 5, 'name': 'Bestune', 'image': 'bestune-brand.jpg'},
              {'id': 4, 'name': 'JAC', 'image': 'jac-brand.jpg'},
              {'id': 7, 'name': 'Haval'},
            ],
          },
          'products': [],
          'pagination': {'total': 30},
        },
      });
    }

    final productImage = switch (brandId) {
      4 => 'jac-car.jpg',
      5 => 'bestune-car.jpg',
      6 => 'byd-car.jpg',
      _ => null,
    };
    final modelCount = switch (brandId) {
      4 => 8,
      5 => 3,
      6 => 12,
      _ => 0,
    };
    return CatalogResponseDto.fromJson({
      'success': true,
      'data': {
        'products': [
          {
            'id': brandId,
            'name': 'Model',
            'slug': 'model-$brandId',
            'gallery': [productImage],
          },
        ],
        'pagination': {'total': modelCount},
      },
    });
  }
}
