import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/features/profile_nav_bar/presentation/widgets/profile_nav_bar_button.dart';

void main() {
  testWidgets('hides the count badge when the count is zero', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ProfileNavigatiomButton(
            name: 'Уведомления',
            count: 0,
            onPressed: _noop,
          ),
        ),
      ),
    );

    expect(find.text('Уведомления'), findsOneWidget);
    expect(find.text('0'), findsNothing);
  });

  testWidgets('shows a non-zero count badge', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ProfileNavigatiomButton(
            name: 'Мои заявки',
            count: 3,
            onPressed: _noop,
          ),
        ),
      ),
    );

    expect(find.text('Мои заявки'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
  });
}

void _noop() {}
