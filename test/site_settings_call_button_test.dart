import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/features/site_settings/presentation/widgets/site_settings_call_button.dart';

void main() {
  testWidgets('renders the call-us action in blue', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SiteSettingsCallButton(
            kind: SitePhoneKind.consultation,
            labelPrefix: 'Позвонить нам:',
          ),
        ),
      ),
    );

    final button = tester.widget<TextButton>(find.byType(TextButton));
    expect(button.style?.foregroundColor?.resolve({}), const Color(0xFF315EFF));
    expect(find.text('Позвонить нам: +375 (15) 255-00-00'), findsOneWidget);
  });
}
