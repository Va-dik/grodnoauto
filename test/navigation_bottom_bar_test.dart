import 'package:bottom_bar/bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('notifications item fits without overflow on compact screens', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          bottomNavigationBar: BottomBar(
            selectedIndex: 3,
            itemPadding: const EdgeInsets.symmetric(
              vertical: 10,
              horizontal: 4,
            ),
            onTap: (_) {},
            items: const [
              BottomBarItem(
                icon: Icon(Icons.home),
                title: Text('Главная'),
                activeColor: Colors.black,
                backgroundColorOpacity: 1,
                activeIconColor: Colors.white,
                activeTitleColor: Colors.white,
              ),
              BottomBarItem(
                icon: Icon(Icons.list),
                title: Text('Каталог'),
                activeColor: Colors.black,
                backgroundColorOpacity: 1,
                activeIconColor: Colors.white,
                activeTitleColor: Colors.white,
              ),
              BottomBarItem(
                icon: Icon(Icons.shopping_cart_outlined),
                title: Text('Заявки'),
                activeColor: Colors.black,
                backgroundColorOpacity: 1,
                activeIconColor: Colors.white,
                activeTitleColor: Colors.white,
              ),
              BottomBarItem(
                icon: Icon(Icons.notifications_outlined),
                title: Text('Уведомления'),
                activeColor: Colors.black,
                backgroundColorOpacity: 1,
                activeIconColor: Colors.white,
                activeTitleColor: Colors.white,
              ),
              BottomBarItem(
                icon: Icon(Icons.person),
                title: Text('Профиль'),
                activeColor: Colors.black,
                backgroundColorOpacity: 1,
                activeIconColor: Colors.white,
                activeTitleColor: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 800));

    expect(tester.takeException(), isNull);
    expect(find.text('Уведомления'), findsOneWidget);
  });
}
