import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/features/garage/data/dto/service_history_dto.dart';

void main() {
  test('parses the 1C car history response fields', () {
    final response = ServiceHistoryResponseDto.fromJson({
      'data': [
        {
          'date_order': '2025-02-13',
          'type_order': 'Сервисный центр HAVAL',
          'request_order': 'Мойка автомобиля',
          'file': 'report.pdf',
          'cost': 125.5,
          'completed_works': 'Замена масла',
          'recommended_works': '',
        },
      ],
    });

    final entry = response.data.single.toEntity();
    expect(entry.date, '2025-02-13');
    expect(entry.serviceCenter, 'Сервисный центр HAVAL');
    expect(entry.title, 'Мойка автомобиля');
    expect(entry.file, 'report.pdf');
    expect(entry.cost, '125.5');
  });

  test('treats a null data field as an empty history', () {
    final response = ServiceHistoryResponseDto.fromJson({'data': null});

    expect(response.data, isEmpty);
  });
}
