import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/features/info/data/dto/info_response_dto.dart';
import 'package:grodno_sto/src/features/info/domain/entities/info_item.dart';

void main() {
  test('parses discount and blog collections from info list response', () {
    final response = InfoListResponseDto.fromJson({
      'success': true,
      'data': {
        'discounts': [
          {
            'id': 4,
            'name': 'Скидка на сервис',
            'slug': 'service-sale',
            'short_description': 'Кратко',
            'image': '/storage/sale.jpg',
            'created_at': '2026-10-15T10:00:00Z',
          },
        ],
        'news': [
          {
            'id': 9,
            'name': 'Новая новость',
            'slug': 'new-post',
            'description': 'Подробный текст',
          },
        ],
      },
    });

    expect(response.success, isTrue);
    expect(
      response.data!.discounts.single
          .toEntity(InfoItemType.discount)
          .previewDescription,
      'Кратко',
    );
    expect(
      response.data!.news.single.toEntity(InfoItemType.blog).description,
      'Подробный текст',
    );
  });

  test('parses a detail response and its discriminator', () {
    final response = InfoDetailResponseDto.fromJson({
      'success': true,
      'data': {
        'type': 'blog',
        'item': {
          'id': 9,
          'name': 'Новая новость',
          'slug': 'new-post',
          'description': 'Подробный текст',
          'created_at': '2026-10-15T10:00:00Z',
        },
      },
    });
    final item = InfoItemDto.fromJson(response.data!.item)
        .toEntity(InfoItemType.blog);

    expect(response.success, isTrue);
    expect(response.data!.type, 'blog');
    expect(item.type, InfoItemType.blog);
    expect(item.createdAt, DateTime.parse('2026-10-15T10:00:00Z'));
  });
}
