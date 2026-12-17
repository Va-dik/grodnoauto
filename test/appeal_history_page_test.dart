import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/features/appeal_history/presentation/pages/appeal_history_page.dart';
import 'package:grodno_sto/src/features/catalog/presentation/widgets/photo_carousel/photo_carousel.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/order.dart';

void main() {
  testWidgets('shows ticket media in a carousel with its timestamp', (
    tester,
  ) async {
    final createdAt = DateTime(2026, 1, 2, 3, 4).toIso8601String();
    final order = Order(
      id: 45678,
      number: 45678,
      name: 'Оценка ремонта',
      type: 2,
      description: 'Марка: 123\nОписание проблемы: test',
      media: const ['https://example.com/car.jpg'],
      createdAt: createdAt,
    );

    await tester.pumpWidget(MaterialApp(home: AppealHistoryPage(order: order)));
    await tester.pump();

    expect(find.byType(PhotoCarouselWidget), findsOneWidget);
    expect(find.byType(PageView), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(PhotoCarouselWidget),
        matching: find.byType(Row),
      ),
      findsNothing,
    );
    expect(
      find.text(_formatDateTime(DateTime.parse(createdAt).toLocal())),
      findsOneWidget,
    );
    expect(find.text('Марка: 123\nОписание проблемы:\ntest'), findsOneWidget);
  });

  testWidgets('shows the carousel indicator for multiple photos', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: SizedBox(
          width: 360,
          height: 200,
          child: const PhotoCarouselWidget(
            images: [
              'https://example.com/first.jpg',
              'https://example.com/second.jpg',
            ],
          ),
        ),
      ),
    );

    expect(
      find.descendant(
        of: find.byType(PhotoCarouselWidget),
        matching: find.byType(Row),
      ),
      findsOneWidget,
    );
  });
}

String _formatDateTime(DateTime date) =>
    '${date.day.toString().padLeft(2, '0')}.'
    '${date.month.toString().padLeft(2, '0')}.${date.year} '
    '${date.hour.toString().padLeft(2, '0')}:'
    '${date.minute.toString().padLeft(2, '0')}';
