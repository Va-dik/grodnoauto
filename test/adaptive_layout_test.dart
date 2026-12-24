import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';

void main() {
  group('AdaptiveLayout.textScaleFactorForWidth', () {
    test('uses the reference scale on a standard phone width', () {
      expect(AdaptiveLayout.textScaleFactorForWidth(390), 1);
    });

    test('changes smoothly and remains bounded on narrow screens', () {
      final narrowScale = AdaptiveLayout.textScaleFactorForWidth(320);
      expect(narrowScale, greaterThanOrEqualTo(0.96));
      expect(narrowScale, lessThan(1));
    });

    test('increases typography moderately on tablets', () {
      final tabletScale = AdaptiveLayout.textScaleFactorForWidth(768);
      expect(tabletScale, greaterThan(1));
      expect(tabletScale, lessThanOrEqualTo(1.10));
    });

    test('does not continue growing on very wide windows', () {
      expect(AdaptiveLayout.textScaleFactorForWidth(1600), 1.10);
    });
  });

  group('AdaptiveLayout.gridColumnCount', () {
    test('keeps one column on a phone', () {
      expect(
        AdaptiveLayout.gridColumnCount(
          390,
          minItemWidth: 280,
          horizontalPadding: 16,
        ),
        1,
      );
    });

    test('uses two columns on a portrait tablet', () {
      expect(
        AdaptiveLayout.gridColumnCount(
          768,
          minItemWidth: 280,
          horizontalPadding: 12,
        ),
        2,
      );
    });

    test('adds columns only while cards retain their minimum width', () {
      expect(
        AdaptiveLayout.gridColumnCount(
          1024,
          minItemWidth: 280,
          horizontalPadding: 16,
        ),
        3,
      );
    });
  });
}
