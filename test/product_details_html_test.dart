import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/features/product/presentation/widgets/product_details_html.dart';

void main() {
  testWidgets('wraps product feature tags without horizontal overflow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: ProductDetailsHtml(
              html: '''
                <ul class="stripes" style="display:flex; flex-wrap:wrap; gap:6px">
                  <li style="padding:5px 11px">Камера заднего вида</li>
                  <li style="padding:5px 11px">Система удержания в полосе</li>
                  <li style="padding:5px 11px">Автоматическое экстренное торможение</li>
                </ul>
              ''',
              onTapUrl: (_) async => true,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Камера заднего вида'), findsOneWidget);
    expect(find.text('Система удержания в полосе'), findsOneWidget);
    expect(find.text('Автоматическое экстренное торможение'), findsOneWidget);
  });
}
