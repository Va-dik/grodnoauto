import 'package:grodno_sto/src/features/orders/data/dto/add_order_comment_request_dto.dart';
import 'package:grodno_sto/src/features/orders/data/dto/create_modal_order_request_dto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grodno_sto/src/features/orders/data/dto/create_order_request_dto.dart';
import 'package:grodno_sto/src/features/orders/data/dto/orders_response_dto.dart';
import 'package:grodno_sto/src/features/orders/data/dto/order_dto.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/add_order_comment_input.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/create_modal_order_input.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/create_order_input.dart';

void main() {
  test('maps profile request data and nested car/comments to entities', () {
    final response = OrdersResponseDto.fromJson({
      'success': true,
      'data': {
        'tickets': [
          {
            'id': 47,
            'number': 501,
            'name': 'Запись на СТО',
            'phone': '+375291234567',
            'status': 'IN_PROGRESS',
            'type': 6,
            'description': 'Замена масла',
            'media': ['photo.jpg'],
            'car': {
              'brand': 'Haval',
              'model': 'Jolion',
              'year': 2024,
              'vin': 'XTA123',
            },
            'comments': [
              {
                'id': 8,
                'title': 'Мастер',
                'message': 'Заявка принята',
                'type': 'ADMIN',
                'created_at': '2026-10-15T10:00:00Z',
              },
            ],
            'created_at': '2026-10-15T09:00:00Z',
          },
        ],
      },
    });

    final order = response.data!.tickets.single.toEntity();
    expect(order.id, 47);
    expect(order.number, 501);
    expect(order.status, 'IN_PROGRESS');
    expect(order.car?.model, 'Jolion');
    expect(order.comments.single.message, 'Заявка принята');
    expect(order.media, ['photo.jpg']);
  });

  test('serializes only supplied create-request values using API keys', () {
    final request = const CreateOrderInput(
      type: 6,
      shopId: 3,
      carId: 9,
      name: 'Запись на СТО',
      phone: '+375291234567',
      description: 'Плановое обслуживание',
    ).toDto();

    expect(request.toJson(), {
      'type': 6,
      'shopId': 3,
      'carId': 9,
      'name': 'Запись на СТО',
      'phone': '+375291234567',
      'description': 'Плановое обслуживание',
    });
  });

  test('parses created ticket response', () {
    final response = CreateOrderResponseDto.fromJson({
      'success': true,
      'ticket': {'id': 14, 'name': 'Консультация', 'type': 7},
    });

    expect(response.success, isTrue);
    expect(response.ticket!.toEntity().id, 14);
  });

  test('normalizes nullable API media and comments', () {
    final order = OrderDto.fromJson({
      'id': 15,
      'name': 'Заявка',
      'media': null,
      'comments': null,
    });

    expect(order.media, isEmpty);
    expect(order.comments, isEmpty);
  });

  test('normalizes media returned as strings, maps or keyed objects', () {
    final fromStrings = OrderDto.fromJson({
      'id': 16,
      'name': 'Заявка',
      'media': ['storage/tickets/1.jpg', '/storage/tickets/2.jpg'],
    });
    final fromObjects = OrderDto.fromJson({
      'id': 17,
      'name': 'Заявка',
      'media': [
        {'path': 'storage/tickets/3.jpg'},
        {'url': 'https://grodnoauto.by/storage/tickets/4.jpg'},
      ],
    });
    final fromMap = OrderDto.fromJson({
      'id': 18,
      'name': 'Заявка',
      'media': {
        '0': 'storage/tickets/5.jpg',
        '1': {'path': 'storage/tickets/6.jpg'},
      },
    });
    final fromMediaObjects = OrderDto.fromJson({
      'id': 19,
      'name': 'Заявка',
      'media': [
        {'original_url': 'https://grodnoauto.by/storage/tickets/7.jpg'},
        {'full_url': 'https://grodnoauto.by/storage/tickets/8.jpg'},
      ],
    });

    expect(fromStrings.media, [
      'storage/tickets/1.jpg',
      '/storage/tickets/2.jpg',
    ]);
    expect(fromObjects.media, [
      'storage/tickets/3.jpg',
      'https://grodnoauto.by/storage/tickets/4.jpg',
    ]);
    expect(fromMap.media, ['storage/tickets/5.jpg', 'storage/tickets/6.jpg']);
    expect(fromMediaObjects.media, [
      'https://grodnoauto.by/storage/tickets/7.jpg',
      'https://grodnoauto.by/storage/tickets/8.jpg',
    ]);
  });

  test('serializes modal application fields with API keys', () {
    final request = const CreateModalOrderInput(
      title: 'Запрос по автомобилю',
      typeId: 11,
      phone: '+375291234567',
      productId: 344,
      message: 'Можно узнать комплектацию?',
    ).toDto();

    expect(request.toJson(), {
      'title': 'Запрос по автомобилю',
      'typeId': 11,
      'phone': '+375291234567',
      'product_id': 344,
      'message': 'Можно узнать комплектацию?',
    });
  });

  test('serializes comment request with ticketId and message', () {
    final request = const AddOrderCommentInput(
      ticketId: 47,
      message: 'Подскажите статус заявки',
    ).toDto();

    expect(request.toJson(), {
      'ticketId': 47,
      'message': 'Подскажите статус заявки',
    });
  });
}
