import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/features/site_pages/data/dto/site_page_dto.dart';

void main() {
  test('reads ordered blocks beside page in detail response', () {
    final response = SitePageDetailResponseDto.fromJson({
      'success': true,
      'data': {
        'page': {
          'id': 28,
          'name': 'Bestune центр',
          'slug': 'bestune-centr',
          'show_in_services': true,
          'content': '<p>Legacy page content</p>',
        },
        'blocks': [
          {
            'id': 60,
            'type': 'contact_card',
            'order': 2,
            'data': {'phone': '+375 29 123-45-67'},
          },
          {
            'id': 58,
            'type': 'hero',
            'order': 0,
            'data': {'title': 'Bestune', 'modal_button_text': 'Записаться'},
          },
        ],
      },
    });

    final page = response.page!.toEntity();
    expect(page.title, 'Bestune центр');
    expect(page.slug, 'bestune-centr');
    expect(page.description, '<p>Legacy page content</p>');
    expect(page.blocks.map((block) => block.type), ['hero', 'contact_card']);
    expect(page.blocks.last.data['phone'], '+375 29 123-45-67');
  });

  test('maps show_in_services from page summaries', () {
    final response = SitePagesResponseDto.fromJson({
      'success': true,
      'data': {
        'pages': [
          {
            'id': 3,
            'name': 'VW Центр',
            'slug': 'vw-centr',
            'show_in_services': true,
          },
          {
            'id': 8,
            'name': 'О нас',
            'slug': 'about',
            'show_in_services': false,
          },
        ],
      },
    });

    expect(response.pages.map((page) => page.toEntity().showInServices), [
      true,
      false,
    ]);
  });
}
