import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/features/garage/presentation/utils/garage_date_formatter.dart';

void main() {
  const formatter = GarageDateFormatter();

  test('formats API ISO dates as day.month.year', () {
    expect(formatter.format('2026-09-25'), '25.09.2026');
    expect(formatter.format('2025-02-13T10:30:00Z'), '13.02.2025');
  });

  test('keeps already localized dates in a consistent format', () {
    expect(formatter.format('5.2.2025'), '05.02.2025');
    expect(formatter.format('05.02.2025 г.'), '05.02.2025');
  });

  test('preserves invalid values and handles missing dates', () {
    expect(formatter.format('неизвестно'), 'неизвестно');
    expect(formatter.format('31.02.2025'), '31.02.2025');
    expect(formatter.format('  '), isNull);
    expect(formatter.format(null), isNull);
  });
}
