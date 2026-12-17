import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/core/presentation/widgets/app_snack_bar/app_snack_bar.dart';

void main() {
  test('status constructors use their semantic colors and floating style', () {
    final success = AppSnackBar.success('Готово');
    final error = AppSnackBar.error('Ошибка');
    final warning = AppSnackBar.warning('Проверьте данные');

    expect(success.backgroundColor, const Color(0xFF168A52));
    expect(error.backgroundColor, const Color(0xFFB3261E));
    expect(warning.backgroundColor, const Color(0xFFFFD166));
    expect(success.behavior, SnackBarBehavior.floating);
    expect(error.behavior, SnackBarBehavior.floating);
    expect(warning.behavior, SnackBarBehavior.floating);
  });

  test('custom constructor accepts custom message, colors, and icon', () {
    final snackBar = AppSnackBar.custom(
      message: 'Сохранено',
      backgroundColor: Colors.blue,
      foregroundColor: Colors.yellow,
      icon: Icons.cloud_done,
    );

    expect(snackBar.backgroundColor, Colors.blue);
    expect(snackBar.behavior, SnackBarBehavior.floating);
    expect(snackBar.content, isA<Widget>());
  });

  testWidgets('custom message and icon are displayed', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                AppSnackBar.custom(
                  message: 'Сохранено',
                  icon: Icons.cloud_done,
                ),
              ),
              child: const Text('Показать'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Показать'));
    await tester.pump();

    expect(find.text('Сохранено'), findsOneWidget);
    expect(find.byIcon(Icons.cloud_done), findsOneWidget);
  });
}
