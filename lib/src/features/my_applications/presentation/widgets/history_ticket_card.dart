import 'package:flutter/material.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/order.dart';

class HistoryTicketCard extends StatelessWidget {
  const HistoryTicketCard({super.key, required this.order, this.onTap});

  final Order order;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final mutedColor = Colors.black.withValues(alpha: 0.4);
    final car = order.car;
    final carName = [
      car?.brand,
      car?.model,
    ].where((value) => value?.isNotEmpty == true).join(' ');

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          border: Border.all(color: const Color(0xFF989AAB)),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      order.name,
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: mutedColor,
                      ),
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
              const SizedBox(height: 2),
              Text(
                '№${order.number ?? order.id} от ${_formatDate(order.createdAt)}',
                style: textTheme.bodyMedium?.copyWith(color: mutedColor),
              ),
              if (carName.isNotEmpty ||
                  car?.year != null ||
                  car?.vin != null) ...[
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.directions_car_outlined,
                      size: 40,
                      color: mutedColor,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (carName.isNotEmpty)
                            Text(
                              carName,
                              style: textTheme.headlineSmall?.copyWith(
                                color: mutedColor,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          if (car?.year != null)
                            Text(
                              'Год выпуска: ${car!.year}',
                              style: textTheme.bodySmall?.copyWith(
                                color: mutedColor,
                              ),
                            ),
                          if (car?.vin?.isNotEmpty == true)
                            Text(
                              'VIN: ${car!.vin}',
                              style: textTheme.bodySmall?.copyWith(
                                color: mutedColor,
                              ),
                            ),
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
                  style: textTheme.bodyMedium?.copyWith(color: mutedColor),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

String _formatDate(String? value) {
  if (value == null) return 'дата не указана';
  final date = DateTime.tryParse(value)?.toLocal();
  if (date == null) return value;
  return '${date.day.toString().padLeft(2, '0')}.'
      '${date.month.toString().padLeft(2, '0')}.${date.year} г.';
}
