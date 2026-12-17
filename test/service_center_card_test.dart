import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/core/components/style/text_style/text_style_theme.dart';
import 'package:grodno_sto/src/core/data/models/service_center/service_center_model.dart';
import 'package:grodno_sto/src/features/services/presentation/widgets/service_center_card.dart';

void main() {
  testWidgets('aligns city to the same right edge across cards', (
    tester,
  ) async {
    const cardWidth = 350.0;
    tester.view.physicalSize = const Size(393, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(
          textTheme: TextStyleTheme.lightTextTheme.apply(fontSizeFactor: 0.8),
        ),
        home: Scaffold(
          body: SizedBox(
            width: cardWidth,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ServiceCenterCard(
                  serviceCenter: ServiceCenterModel(
                    id: 1,
                    name: 'Сервис JAC',
                    city: 'Гродно',
                    openingHours: 'ПН-ВС 8.00-20.00',
                  ),
                ),
                SizedBox(height: 12),
                ServiceCenterCard(
                  serviceCenter: ServiceCenterModel(
                    id: 2,
                    name: 'Сервис LADA',
                    city: 'Гродно',
                    openingHours: 'ПН-ВС 8.00-20.00 (обеденный перерыв)',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    expect(tester.getTopRight(find.text('Гродно').first).dx, cardWidth - 11);
    expect(tester.getTopRight(find.text('Гродно').last).dx, cardWidth - 11);
    final hoursBadges = find.byWidgetPredicate(
      (widget) =>
          widget is Container &&
          widget.decoration is BoxDecoration &&
          (widget.decoration! as BoxDecoration).color ==
              const Color(0xFFE8E8E8),
    );
    expect(tester.getSize(hoursBadges.first).width, lessThan(200));
    expect(tester.getSize(hoursBadges.last).width, lessThanOrEqualTo(214));
  });

  testWidgets('renders service location, hours and contact actions', (
    tester,
  ) async {
    String? copiedText;
    var infoOpened = false;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copiedText =
              (call.arguments as Map<Object?, Object?>)['text'] as String;
        }
        return null;
      },
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Padding(
            padding: EdgeInsets.all(16),
            child: ServiceCenterCard(
              serviceCenter: ServiceCenterModel(
                id: 1,
                name: 'Автоцентр Электромобилей BYD',
                city: 'Гродно',
                address: 'Пр-т Космонавтов, 68/3 (2 линия)',
                phone: '7791',
                openingHours: 'ПН-ВС 8.00-20.00',
                email: 'info@grodnoauto.by',
              ),
              infoPageTitle: 'Bestune центр',
              onInfoTap: () => infoOpened = true,
            ),
          ),
        ),
      ),
    );

    expect(find.text('Автоцентр Электромобилей BYD'), findsOneWidget);
    expect(find.text('Гродно'), findsOneWidget);
    expect(find.text('ПН-ВС 8.00-20.00'), findsOneWidget);
    expect(find.text('Пр-т Космонавтов, 68/3 (2 линия)'), findsOneWidget);
    expect(find.text('7791'), findsOneWidget);
    expect(find.text('info@grodnoauto.by'), findsOneWidget);

    await tester.tap(find.text('Bestune центр'));
    await tester.pump();
    expect(infoOpened, isTrue);

    await tester.tap(find.text('7791'));
    await tester.pump();
    expect(copiedText, '7791');
    expect(find.text('Скопировано в буфер обмена.'), findsOneWidget);

    await tester.tap(find.text('info@grodnoauto.by'));
    await tester.pump();
    expect(copiedText, 'info@grodnoauto.by');
  });
}
