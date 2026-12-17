import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/features/catalog/data/dto/catalog_response_dto.dart';
import 'package:grodno_sto/src/features/catalog/data/dto/product_dto.dart';

void main() {
  test('maps actual catalog response fields and product variants', () {
    final product = ProductDto.fromJson({
      'id': 344,
      'name': 'JAC T8 PRO',
      'slug': 'jac-t8-pro',
      'promo_url': 'https://example.com/promo',
      'main_image': null,
      'gallery': ['image-1.jpg', 'image-2.jpg'],
      'shop_price': '113800.00',
      'shop_products_web': [
        {'price': '113800.00', 'discounted_price': '0.00', 'in_stock': 1},
      ],
      'brand': {'name': 'JAC'},
      'category': {'name': 'Новые авто', 'slug': 'novye-avto'},
      'attributes': [
        {
          'name': 'Коробка передач',
          'variants': [
            {
              'name': 'Механическая',
              'pivot': {'product_id': 344},
            },
            {
              'name': 'Автомат',
              'pivot': {'product_id': 382},
            },
          ],
        },
      ],
    }).toEntity();

    expect(product.id, 344);
    expect(product.promoUrl, 'https://example.com/promo');
    expect(product.price, 113800.0);
    expect(product.originalPrice, isNull);
    expect(product.isAvailable, isTrue);
    expect(product.imageUrls, ['image-1.jpg', 'image-2.jpg']);
    expect(product.isPriceReduced, isFalse);
    expect(product.brandName, 'JAC');
    expect(product.categorySlug, 'novye-avto');
    expect(product.characteristics, ['Коробка передач: Механическая']);
  });

  test('uses discounted price and marks discounted product', () {
    final product = ProductDto.fromJson({
      'id': 354,
      'name': 'BYD Yuan UP',
      'slug': 'byd-yuan-up',
      'shop_price': '72900.00',
      'shop_products_web': [
        {'price': '72900.00', 'discounted_price': '66900.00', 'in_stock': 1},
      ],
    }).toEntity();

    expect(product.price, 66900.0);
    expect(product.originalPrice, 72900.0);
    expect(product.isPriceReduced, isTrue);
    expect(product.isAvailable, isTrue);
  });

  test('maps every product metka and its API colors', () {
    final product = ProductDto.fromJson({
      'id': 344,
      'name': 'JAC T8 PRO',
      'slug': 'jac-t8-pro',
      'metkas': [
        {
          'id': 7,
          'name': 'Новинка',
          'colorBackground': '#000000',
          'colorText': '#ffffff',
          'activeMain': 1,
        },
        {
          'id': 36,
          'name': '5 лет гарантии',
          'colorBackground': '#d72d88',
          'colorText': '#fafff5',
          'activeMain': 0,
        },
        {'id': 38, 'name': '  '},
      ],
    }).toEntity();

    expect(product.metkas.map((metka) => metka.name), [
      'Новинка',
      '5 лет гарантии',
    ]);
    expect(product.metkas.first.colorBackground, '#000000');
    expect(product.metkas.first.colorText, '#ffffff');
    expect(product.metkas.first.activeMain, isTrue);
    expect(product.metkas.last.activeMain, isFalse);
  });

  test('sorts summary characteristics consistently and omits model', () {
    final product = ProductDto.fromJson({
      'id': 344,
      'name': 'JAC T8 PRO',
      'slug': 'jac-t8-pro',
      'attributes': [
        {
          'name': 'Привод',
          'slug': 'privod',
          'variants': [
            {
              'name': 'Полный',
              'pivot': {'product_id': 344},
            },
          ],
        },
        {
          'name': 'Модель',
          'slug': 'model',
          'variants': [
            {
              'name': 'JAC T8 PRO',
              'pivot': {'product_id': 344},
            },
          ],
        },
        {
          'name': 'Тип двигателя',
          'slug': 'tip-dvigatelia',
          'variants': [
            {
              'name': 'Дизель',
              'pivot': {'product_id': 344},
            },
          ],
        },
        {
          'name': 'Коробка передач',
          'slug': 'korobka-peredac',
          'variants': [
            {
              'name': 'Механическая',
              'pivot': {'product_id': 344},
            },
          ],
        },
        {
          'name': 'Мощность',
          'slug': 'moshhnost',
          'variants': [
            {
              'name': '150 л.с.',
              'pivot': {'product_id': 344},
            },
          ],
        },
      ],
    }).toEntity();

    expect(product.characteristics, [
      'Мощность: 150 л.с.',
      'Коробка передач: Механическая',
      'Тип двигателя: Дизель',
      'Привод: Полный',
    ]);
  });

  test('maps characteristic variants returned without a pivot', () {
    final product = ProductDto.fromJson({
      'id': 344,
      'name': 'JAC T8 PRO',
      'slug': 'jac-t8-pro',
      'attributes': [
        {
          'name': 'Коробка передач',
          'slug': 'korobka-peredac',
          'variants': [
            {'name': 'Механическая'},
            {
              'name': 'Автомат',
              'pivot': {'product_id': 382},
            },
          ],
        },
      ],
    }).toEntity();

    expect(product.characteristics, ['Коробка передач: Механическая']);
  });

  test('parses paginated products returned as a keyed map', () {
    final response = CatalogResponseDto.fromJson({
      'success': true,
      'data': {
        'filters': {
          'brands': [
            {'id': 12, 'name': 'JAC', 'slug': 'jac', 'image': 'brands/jac.jpg'},
          ],
        },
        'products': {
          '11': {'id': 501, 'name': 'Product A', 'slug': 'product-a'},
          '12': {'id': 502, 'name': 'Product B', 'slug': 'product-b'},
        },
        'pagination': {
          'current_page': 2,
          'last_page': 2,
          'per_page': 11,
          'total': 19,
        },
      },
    });

    expect(response.data!.products.map((product) => product.id), [501, 502]);
    expect(response.data!.pagination!.currentPage, 2);
    expect(response.data!.pagination!.lastPage, 2);
    expect(response.data!.filters!.brands.single.id, 12);
    expect(response.data!.filters!.brands.single.image, 'brands/jac.jpg');
  });

  test('parses catalog filters and map-shaped dynamic attributes', () {
    final response = CatalogResponseDto.fromJson({
      'success': true,
      'data': {
        'filters': {
          'brands': [
            {'id': 130, 'name': 'JAC'},
          ],
          'metkas': [
            {'id': 10, 'name': 'Цена снижена'},
          ],
          'shops': [
            {'id': 62, 'name': 'Автосалон JAC'},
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
              'name': 'Тип батареи',
              'slug': 'tip-batarei',
              'filter': 0,
              'variants': [
                {'id': 901, 'name': 'Литий-ионная'},
              ],
            },
          },
        },
        'products': [],
        'pagination': {'current_page': 1, 'last_page': 1, 'total': 0},
      },
    });

    final filters = response.data!.filters!;
    expect(filters.brands.single.name, 'JAC');
    expect(filters.metkas.single.id, 10);
    expect(filters.shops.single.name, 'Автосалон JAC');
    expect(filters.filterAttributeVariant, hasLength(2));
    expect(filters.filterAttributeVariant.first.filter, isTrue);
    expect(filters.filterAttributeVariant.first.variants.single.id, 777);
    expect(filters.filterAttributeVariant.last.filter, isFalse);
  });
}
