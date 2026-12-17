import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/core/presentation/utils/app_link_handler.dart';

void main() {
  // Относительные ссылки блоков ведут на боевой сайт, не на landing.
  final siteRoot = Uri.parse('https://grodnoauto.by/');

  test('resolves a relative path against the site root', () {
    expect(
      const AppLinkHandler().resolve('/contact-us'),
      siteRoot.resolve('/contact-us'),
    );
  });

  test('adds https to a bare domain URL', () {
    expect(
      const AppLinkHandler().resolve('www.example.com/contact'),
      Uri.parse('https://www.example.com/contact'),
    );
  });

  test('resolves protocol-relative URLs without changing their host', () {
    expect(
      const AppLinkHandler().resolve('//example.com/contact'),
      Uri.parse('https://example.com/contact'),
    );
  });

  test('preserves supported schemes and rejects unsupported schemes', () {
    final phone = const AppLinkHandler().resolve('tel:+375 (29) 123-45-67');
    expect(phone?.scheme, 'tel');
    expect(phone?.path, '+375291234567');
    expect(
      const AppLinkHandler().resolve('mailto:test@example.com')?.scheme,
      'mailto',
    );
    expect(const AppLinkHandler().resolve('javascript:alert(1)'), isNull);
    expect(const AppLinkHandler().resolve('#'), isNull);
  });
}
