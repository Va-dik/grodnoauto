import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/features/product/data/dto/product_details_response_dto.dart';
import 'package:grodno_sto/src/features/product/domain/entities/product_details.dart';

void main() {
  test('maps Product API response with attributes that have no pivot', () {
    final response = ProductDetailsResponseDto.fromJson({
      'success': true,
      'data': {
        'product': {
          'id': 344,
          'name': 'JAC T8 PRO',
          'slug': 'jac-t8-pro',
          'promo_url': 'https://example.com/promo',
          'sostav': '<p>Состав товара</p>',
          'dop_info': '<p>Дополнительно</p>',
          'gallery': ['photo-1.jpg', 'photo-2.jpg'],
          'shop_products_web': [
            {
              'price': '113800.00',
              'discounted_price': '0.00',
              'quantity': 1,
              'in_stock': 1,
            },
          ],
          'attributes': [
            {
              'name': 'Модель',
              'slug': 'model',
              'variants': [
                {'name': 'JAC T8 PRO'},
              ],
            },
            {
              'name': 'Коробка передач',
              'slug': 'korobka-peredac',
              'variants': [
                {'name': 'Механическая'},
              ],
            },
          ],
          'brand': {'name': 'JAC'},
          'category': {'name': 'Новые авто'},
        },
        'uniqueAttributes': [],
        'productsUnical': [],
      },
    });

    final product = response.data!.product!.toEntity();
    expect(product.name, 'JAC T8 PRO');
    expect(product.promoUrl, 'https://example.com/promo');
    expect(product.sostav, '<p>Состав товара</p>');
    expect(product.additionalInfo, '<p>Дополнительно</p>');
    expect(product.images, ['photo-1.jpg', 'photo-2.jpg']);
    expect(product.price, 113800.0);
    expect(product.isAvailable, isTrue);
    expect(product.specifications, [
      const ProductSpecification(
        name: 'Модель',
        value: 'JAC T8 PRO',
        group: ProductSpecificationGroup.modification,
      ),
      const ProductSpecification(
        name: 'Коробка передач',
        value: 'Механическая',
      ),
    ]);
  });

  test('filters attribute variants belonging to other products', () {
    final product = ProductDetailsResponseDto.fromJson({
      'data': {
        'product': {
          'id': 344,
          'name': 'JAC T8 PRO',
          'slug': 'jac-t8-pro',
          'attributes': [
            {
              'name': 'Система помощи при спуске',
              'variants': [
                {
                  'name': 'Есть',
                  'pivot': {'product_id': 344},
                },
                {
                  'name': 'Нет',
                  'pivot': {'product_id': 382},
                },
              ],
            },
          ],
        },
      },
    }).data!.product!.toEntity();

    expect(product.specifications, [
      const ProductSpecification(
        name: 'Система помощи при спуске',
        value: 'Есть',
      ),
    ]);
  });

  test('maps all product metkas with their API colors', () {
    final product = ProductDetailsResponseDto.fromJson({
      'data': {
        'product': {
          'id': 344,
          'name': 'JAC T8 PRO',
          'slug': 'jac-t8-pro',
          'metkas': [
            {
              'id': 19,
              'name': 'Made in Belarus',
              'colorBackground': '#dd0e0e',
              'colorText': '#77bc21',
              'activeMain': 1,
              'pivot': {'product_id': 344, 'metka_id': 19},
            },
            {
              'id': 35,
              'name': 'ДИЗЕЛЬНЫЙ',
              'colorBackground': '#08916f',
              'colorText': '#ffffff',
              'activeMain': 0,
              'pivot': {'product_id': 344, 'metka_id': 35},
            },
          ],
        },
      },
    }).data!.product!.toEntity();

    expect(product.metkas.map((metka) => metka.name), [
      'Made in Belarus',
      'ДИЗЕЛЬНЫЙ',
    ]);
    expect(product.metkas.first.colorBackground, '#dd0e0e');
    expect(product.metkas.first.colorText, '#77bc21');
    expect(product.metkas.first.activeMain, isTrue);
    expect(product.metkas.last.activeMain, isFalse);
  });
}
