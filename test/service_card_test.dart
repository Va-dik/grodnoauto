import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/features/garage/presentation/widgets/service_card.dart';

void main() {
  testWidgets(
    'shows the request title separately from the short download action',
    (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ServiceCard(
              date: '13.02.2025 г',
              price: '125,50 руб.',
              serviceCenter: 'Сервисный центр HAVAL',
              title: 'Замена масла',
              hasReport: true,
            ),
          ),
        ),
      );

      expect(find.text('Замена масла'), findsOneWidget);
      expect(find.text('Скачать отчёт'), findsOneWidget);
      expect(find.textContaining('Заказ наряд'), findsNothing);
    },
  );

  testWidgets('shows download progress in place of the action button', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ServiceCard(
            date: '13.02.2025 г',
            price: '125,50 руб.',
            serviceCenter: 'Сервисный центр HAVAL',
            title: 'Замена масла',
            hasReport: true,
            isDownloading: true,
            downloadProgress: 0.42,
          ),
        ),
      ),
    );

    expect(find.text('Скачивание отчёта: 42%'), findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    expect(find.text('Скачать отчёт'), findsNothing);
  });
}
