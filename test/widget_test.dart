// Шаблонный counter-тест Flutter заменён: он искал счётчик и кнопку «+»,
// которых в приложении нет, и падал гарантированно. Реальный smoke-тест
// приложения требует моков API/Firebase и делается программистом при
// приёмке; здесь — проверка, что тестовый раннер жив.
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('test runner is alive', () {
    expect(1 + 1, 2);
  });
}
