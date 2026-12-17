import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/features/product/domain/entities/product_details.dart';
import 'package:grodno_sto/src/features/product/presentation/widgets/product_details_badges.dart';

void main() {
  testWidgets('shows detail metkas alongside existing status badges', (
    tester,
  ) async {
    final product = ProductDetails(
      id: 344,
      name: 'JAC T8 PRO',
      slug: 'jac-t8-pro',
      isAvailable: true,
      isPriceReduced: true,
      metkas: const [
        ProductDetailsMetka(
          name: 'Made in Belarus',
          colorBackground: '#dd0e0e',
          colorText: '#77bc21',
        ),
        ProductDetailsMetka(
          name: 'ДИЗЕЛЬНЫЙ',
          colorBackground: '#08916f',
          colorText: '#ffffff',
        ),
      ],
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: ProductDetailsBadges(product: product)),
      ),
    );

    expect(find.text('в наличии'), findsOneWidget);
    expect(find.text('цена снижена'), findsOneWidget);
    expect(find.text('Made in Belarus'), findsOneWidget);
    expect(find.text('ДИЗЕЛЬНЫЙ'), findsOneWidget);
    expect(
      tester.widget<Text>(find.text('Made in Belarus')).style?.color,
      const Color(0xFF77BC21),
    );
  });
}
