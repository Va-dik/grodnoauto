import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/features/site_pages/domain/entities/site_page.dart';
import 'package:grodno_sto/src/features/site_pages/presentation/widgets/site_page_block_renderer.dart';

void main() {
  testWidgets('renders service cards with a light background', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SitePageBlockRenderer(
            block: SitePageBlock(
              id: 1,
              type: 'services_list',
              order: 0,
              data: {
                'items': [
                  {'title': 'Диагностика'},
                ],
              },
            ),
          ),
        ),
      ),
    );

    final card = tester.widget<Card>(find.byType(Card).first);
    expect(card.color, const Color(0xFFFAFAFA));
    expect(card.surfaceTintColor, Colors.transparent);
  });

  testWidgets('renders contact cards with a light background', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SitePageBlockRenderer(
            block: SitePageBlock(
              id: 1,
              type: 'contact_card',
              order: 0,
              data: {
                'title': 'BESTUNE Сервисный центр',
                'address': 'Пр-т Космонавтов, 68',
              },
            ),
          ),
        ),
      ),
    );

    final card = tester.widget<Card>(find.byType(Card).first);
    expect(card.color, const Color(0xFFFAFAFA));
    expect(card.surfaceTintColor, Colors.transparent);
  });

  testWidgets('renders the hero action button black with white text', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SitePageBlockRenderer(
            block: SitePageBlock(
              id: 1,
              type: 'hero',
              order: 0,
              data: {'modal_button_text': 'Записаться'},
            ),
          ),
        ),
      ),
    );

    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.style?.backgroundColor?.resolve({}), Colors.black);
    expect(button.style?.foregroundColor?.resolve({}), Colors.white);
  });
}
