import 'package:flutter/material.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/order.dart';

class ActiveTicketCard extends StatelessWidget {
  const ActiveTicketCard({
    super.key,
    required this.order,
    this.withDetailsButton = false,
    this.onDetailsPressed,
  });

  final Order order;
  final bool withDetailsButton;
  final VoidCallback? onDetailsPressed;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final car = order.car;
    final carName = [
      car?.brand,
      car?.model,
    ].where((value) => value?.isNotEmpty == true).join(' ');

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F4F4),
        border: Border.all(color: const Color(0xFF989AAB)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.name,
                        style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '№${order.number ?? order.id} от ${_formatDate(order.createdAt)}',
                        style: textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                if (order.unreadAdminCommentsCount > 0)
                  Container(
                    constraints: const BoxConstraints(minWidth: 28),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE53935),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '+${order.unreadAdminCommentsCount}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
              ],
            ),
            if (carName.isNotEmpty ||
                car?.year != null ||
                car?.vin != null) ...[
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.directions_car_outlined, size: 40),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (carName.isNotEmpty)
                          Text(
                            carName,
                            style: textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        if (car?.year != null)
                          Text('Год выпуска: ${car!.year}'),
                        if (car?.vin?.isNotEmpty == true)
                          Text('VIN: ${car!.vin}'),
                      ],
                    ),
                  ),
                ],
              ),
            ],
            if (order.description?.isNotEmpty == true) ...[
              const SizedBox(height: 12),
              Text(
                order.description!,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodyMedium,
              ),
            ],
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 16,
                ),
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                  color: Colors.black,
                ),
                child: Text(
                  _statusLabel(order.status),
                  style: textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            if (withDetailsButton) ...[
              const SizedBox(height: 2),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.all(8),
                  side: const BorderSide(color: Color(0xFF989AAB)),
                ),
                onPressed: onDetailsPressed,
                child: Text(
                  'Подробнее',
                  style: textTheme.titleSmall?.copyWith(color: Colors.black),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Подписи — как в админке (`TicketStatus::getName` на бэкенде).
String _statusLabel(String? status) => switch (status) {
  'NEW' => 'Новый',
  'OPENED' => 'Зарезервирован',
  'SEEN' => 'Просмотрен',
  'IN_PROGRESS' => 'Проводится проверка',
  'WAITING_PAYMENT' => 'Ожидает оплаты',
  'CLOSED' => 'Закрыт',
  'REOPENED' => 'Переоткрыт',
  _ => status ?? 'Статус не указан',
};

String _formatDate(String? value) {
  if (value == null) return 'дата не указана';
  final date = DateTime.tryParse(value)?.toLocal();
  if (date == null) return value;
  return '${date.day.toString().padLeft(2, '0')}.'
      '${date.month.toString().padLeft(2, '0')}.${date.year} г.';
}
