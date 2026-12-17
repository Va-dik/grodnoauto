import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/core/presentation/widgets/fullscreen_image_viewer/fullscreen_image_viewer.dart';
import 'package:grodno_sto/src/features/catalog/presentation/widgets/photo_carousel/photo_carousel.dart';

void main() {
  testWidgets('catalog carousel taps propagate to the car card', (
    tester,
  ) async {
    var wasPressed = false;

    await tester.pumpWidget(
      MaterialApp(
        home: CupertinoButton(
          onPressed: () => wasPressed = true,
          child: const SizedBox(
            width: 320,
            height: 320,
            child: PhotoCarouselWidget(images: ['https://example.com/car.png']),
          ),
        ),
      ),
    );
    await tester.pump();

    await tester.tapAt(const Offset(400, 250));

    expect(wasPressed, isTrue);
    expect(find.byType(InteractiveViewer), findsNothing);
  });

  testWidgets('opens product details carousel photos in a full-screen viewer', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: SizedBox(
          width: 320,
          height: 320,
          child: PhotoCarouselWidget(
            images: ['https://example.com/car.png'],
            enableFullscreen: true,
          ),
        ),
      ),
    );
    await tester.pump();

    await tester.tap(find.byType(FullscreenImageTap));
    await tester.pump();

    expect(find.byType(InteractiveViewer), findsOneWidget);
  });

  testWidgets('tapping outside the photo closes the full-screen viewer', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: FullscreenImageTap(
              imageProvider: const NetworkImage('https://example.com/car.png'),
              child: const SizedBox(width: 100, height: 100),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.byType(FullscreenImageTap));
    await tester.pump();
    expect(find.byType(InteractiveViewer), findsOneWidget);

    await tester.tapAt(const Offset(780, 580));
    await tester.pumpAndSettle();

    expect(find.byType(InteractiveViewer), findsNothing);
  });
}
