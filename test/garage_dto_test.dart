import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/features/garage/data/dto/garage_car_dto.dart';
import 'package:grodno_sto/src/features/garage/data/dto/garage_car_update_request_dto.dart';
import 'package:grodno_sto/src/features/garage/domain/entities/garage_car_update_input.dart';

void main() {
  test('parses garage autos and maps vehicle fields into entities', () {
    final response = GarageListResponseDto.fromJson({
      'success': true,
      'data': {
        'autos': [
          {
            'id': 17,
            'brand': 'HAVAL',
            'model': 'JOLION',
            'year': 2024,
            'car_mile': 24000,
            'privod': '4WD',
            'engine_type': 'PETROL',
            'engine_vol': 1.5,
            'engine_power': 150,
            'engine_name': 'GW4B15D',
            'vin': 'XTA211500XXXXXXXX',
            'kpp': 'AUTOMATIC',
            'media': ['/storage/cars/car.jpg'],
            'date_view': '2026-09-25',
            'data': {'trim': 'Premium'},
          },
        ],
      },
    });

    expect(response.success, isTrue);
    final car = response.data!.autos.single.toEntity();
    expect(car.id, 17);
    expect(car.displayName, 'HAVAL JOLION 2024');
    expect(car.mileage, 24000);
    expect(car.engineVolume, 1.5);
    expect(car.engineDetails, contains('бензин'));
    expect(car.transmission, 'AUTOMATIC');
    expect(car.media, ['/storage/cars/car.jpg']);
    expect(car.extraData, {'trim': 'Premium'});
  });

  test('parses an empty garage as an empty autos list', () {
    final response = GarageListResponseDto.fromJson({
      'success': true,
      'data': {'autos': []},
    });

    expect(response.data!.autos, isEmpty);
  });

  test('parses a single car response', () {
    final response = GarageCarResponseDto.fromJson({
      'success': true,
      'data': {
        'auto': {
          'id': 29,
          'brand': 'Volkswagen',
          'model': 'Passat B8',
          'year': '2019',
        },
      },
    });

    expect(
      response.data!.auto!.toEntity().displayName,
      'Volkswagen Passat B8 2019',
    );
  });

  test('serializes required and optional update fields to API names', () {
    final request = const GarageCarUpdateInput(
      id: 17,
      brand: 'HAVAL',
      model: 'JOLION',
      year: 2024,
      vin: 'XTA211500XXXXXXXX',
      mileage: 24000,
      drive: '4WD',
      transmission: 'AUTOMATIC',
    ).toDto();

    expect(request.toJson(), {
      'brand': 'HAVAL',
      'model': 'JOLION',
      'year': 2024,
      'vin': 'XTA211500XXXXXXXX',
      'car_mile': 24000,
      'privod': '4WD',
      'engine_type': null,
      'engine_vol': null,
      'engine_power': null,
      'engine_name': null,
      'type_kuzov': null,
      'reg_number': null,
      'kpp': 'AUTOMATIC',
      'color': null,
      'description': null,
    });
  });

  test('parses successful and failed garage mutations', () {
    final success = GarageActionResponseDto.fromJson({
      'success': true,
      'message': 'Автомобиль удалён',
    });
    final failure = GarageActionResponseDto.fromJson({
      'success': false,
      'message': 'Автомобиль не найден',
    });

    expect(success.success, isTrue);
    expect(success.message, 'Автомобиль удалён');
    expect(failure.success, isFalse);
    expect(failure.message, 'Автомобиль не найден');
  });
}
