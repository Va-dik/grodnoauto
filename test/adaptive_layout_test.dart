import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';

void main() {
  group('AdaptiveLayout.screenSizeForWidth', () {
    test('classes follow Material 3 window size classes', () {
      expect(AdaptiveLayout.screenSizeForWidth(320), AppScreenSize.compact);
      expect(AdaptiveLayout.screenSizeForWidth(402), AppScreenSize.compact);
      expect(AdaptiveLayout.screenSizeForWidth(599), AppScreenSize.compact);
      expect(AdaptiveLayout.screenSizeForWidth(600), AppScreenSize.medium);
      expect(AdaptiveLayout.screenSizeForWidth(744), AppScreenSize.medium);
      expect(AdaptiveLayout.screenSizeForWidth(839), AppScreenSize.medium);
      expect(AdaptiveLayout.screenSizeForWidth(840), AppScreenSize.expanded);
      expect(AdaptiveLayout.screenSizeForWidth(1024), AppScreenSize.expanded);
      expect(AdaptiveLayout.screenSizeForWidth(1199), AppScreenSize.expanded);
      expect(AdaptiveLayout.screenSizeForWidth(1200), AppScreenSize.large);
      expect(AdaptiveLayout.screenSizeForWidth(1366), AppScreenSize.large);
    });
  });

  group('AdaptiveLayout.textScaleFactor', () {
    test('phone buckets are preserved exactly (phone layout unchanged)', () {
      expect(AdaptiveLayout.textScaleFactor(320), 0.8);
      expect(AdaptiveLayout.textScaleFactor(375), 0.8);
      expect(AdaptiveLayout.textScaleFactor(399), 0.8);
      expect(AdaptiveLayout.textScaleFactor(400), 0.9);
      expect(AdaptiveLayout.textScaleFactor(402), 0.9);
      expect(AdaptiveLayout.textScaleFactor(440), 0.9);
      expect(AdaptiveLayout.textScaleFactor(499), 0.9);
      expect(AdaptiveLayout.textScaleFactor(500), 1);
      expect(AdaptiveLayout.textScaleFactor(599), 1);
    });

    test('tablet scale grows smoothly and is capped at 1.35', () {
      expect(AdaptiveLayout.textScaleFactor(600), 1);
      expect(AdaptiveLayout.textScaleFactor(1024), closeTo(1.212, 0.001));
      expect(AdaptiveLayout.textScaleFactor(1366), 1.35);
      expect(AdaptiveLayout.textScaleFactor(2000), 1.35);
      // Нет ступенек: соседние ширины дают близкий масштаб.
      final a = AdaptiveLayout.textScaleFactor(699);
      final b = AdaptiveLayout.textScaleFactor(701);
      expect((b - a).abs(), lessThan(0.01));
    });
  });
}
