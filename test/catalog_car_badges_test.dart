import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/features/catalog/domain/entities/catalog_product.dart';
import 'package:grodno_sto/src/features/catalog/presentation/widgets/catalog_car_card/catalog_car_card.dart';

void main() {
  testWidgets('shows all API metkas alongside stock and discount badges', (
    tester,
  ) async {
    const product = CatalogProduct(
      id: 344,
      name: 'JAC T8 PRO',
      slug: 'jac-t8-pro',
      imageUrls: ['https://example.com/car.jpg'],
      isAvailable: true,
      isPriceReduced: true,
      metkas: [
        CatalogProductMetka(
          id: 7,
          name: 'Новинка',
          colorBackground: '#000000',
          colorText: '#ffffff',
          activeMain: true,
        ),
        CatalogProductMetka(
          id: 36,
          name: '5 лет гарантии',
          colorBackground: '#d72d88',
          colorText: '#fafff5',
          activeMain: false,
        ),
      ],
    );

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: CatalogCarCard(product: product)),
      ),
    );
    await tester.pump();

    expect(find.text('в наличии'), findsOneWidget);
    expect(find.text('цена снижена'), findsOneWidget);
    expect(find.text('Новинка'), findsOneWidget);
    expect(find.text('5 лет гарантии'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
