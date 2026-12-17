import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/features/notifications/data/dto/notification_dto.dart';

void main() {
  test('maps notification response fields to the domain entity', () {
    final response = NotificationListResponseDto.fromJson({
      'status': 'success',
      'data': [
        {
          'id': 23,
          'title': 'Статус заявки изменён',
          'message': 'Заявка принята в работу.',
          'type': 'blue',
          'is_read': false,
          'created_at': '2026-10-15T10:30:00Z',
        },
      ],
      'meta': {'current_page': 1, 'last_page': 4, 'per_page': 20, 'total': 67},
      'unread_count': 2,
    });

    final notification = response.data.single.toEntity();
    expect(notification.id, 23);
    expect(notification.title, 'Статус заявки изменён');
    expect(notification.message, 'Заявка принята в работу.');
    expect(notification.type, 'blue');
    expect(notification.isRead, isFalse);
    expect(notification.createdAt, '2026-10-15T10:30:00Z');
    expect(response.meta?.lastPage, 4);
    expect(response.unreadCount, 2);
  });

  test('accepts numeric and string read flags', () {
    final numericRead = NotificationDto.fromJson({
      'id': 1,
      'title': 'Тест',
      'message': 'Сообщение',
      'type': 'red',
      'is_read': 1,
      'created_at': '2026-10-15T10:30:00Z',
    });
    final stringRead = NotificationDto.fromJson({
      'id': 2,
      'title': 'Тест',
      'message': 'Сообщение',
      'type': 'orange',
      'is_read': 'true',
      'created_at': '2026-10-15T10:30:00Z',
    });

    expect(numericRead.isRead, isTrue);
    expect(stringRead.isRead, isTrue);
  });
}
