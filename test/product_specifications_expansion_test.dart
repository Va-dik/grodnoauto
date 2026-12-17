import 'package:expansion_tile_list/expansion_tile_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('nested specification lists can be toggled repeatedly', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PageStorage(
            bucket: PageStorageBucket(),
            child: ExpansionTileList(
              key: const PageStorageKey<String>('product-specifications-list'),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              initialExpandedIndexes: const [0],
              children: [
                ExpansionTile(
                  title: const Text('Характеристики'),
                  children: [
                    ExpansionTileList(
                      key: const PageStorageKey<String>(
                        'product-specification-sections',
                      ),
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        ExpansionTile(
                          title: const Text('Технические характеристики'),
                          children: const [Text('Тип кузова')],
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Характеристики'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Характеристики'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Технические характеристики'), findsOneWidget);
  });
}
