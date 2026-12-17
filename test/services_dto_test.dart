import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/features/services/data/dto/services_response_dto.dart';

void main() {
  test('parses service hours and maps nullable shop contact details', () {
    final response = ServicesResponseDto.fromJson({
      'success': true,
      'data': {
        'shops': [
          {
            'id': 1,
            'name': 'Автоцентр Электромобилей BYD',
            'city': 'Гродно',
            'address': 'Пр-т Космонавтов, 68/3 (2 линия)',
            'phone': '7791',
            'oclock': 'ПН-ВС 8.00-20.00',
            'email': 'info@grodnoauto.by',
          },
          {'id': 2, 'name': 'Сервис без контактов'},
        ],
      },
    });

    expect(response.success, isTrue);
    expect(response.data!.shops, hasLength(2));

    final service = response.data!.shops.first.toEntity();
    expect(service.name, 'Автоцентр Электромобилей BYD');
    expect(service.city, 'Гродно');
    expect(service.address, 'Пр-т Космонавтов, 68/3 (2 линия)');
    expect(service.phone, '7791');
    expect(service.openingHours, 'ПН-ВС 8.00-20.00');
    expect(service.email, 'info@grodnoauto.by');

    final serviceWithoutContacts = response.data!.shops.last.toEntity();
    expect(serviceWithoutContacts.phone, isNull);
    expect(serviceWithoutContacts.email, isNull);
  });
}
