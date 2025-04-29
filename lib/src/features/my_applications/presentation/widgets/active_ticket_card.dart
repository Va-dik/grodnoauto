import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/data/models/ticket_models/active_ticket_model.dart';

class ActiveTicketCard extends StatelessWidget {
  final ActiveTicketModel ticket;
  final bool withDetailsButton;
  final VoidCallback? onDetailsPressed;

  const ActiveTicketCard({
    super.key,
    required this.ticket,
    this.withDetailsButton = false,
    this.onDetailsPressed,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    const cardColor = Color(0xFFF4F4F4);
    const textColor = Color(0xFF000000);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: cardColor,
        border: Border.all(
          color: const Color(0xFF989AAB),
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Верхняя строка
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ticket.ticket.title,
                        style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: textColor,
                        ),
                      ),
                      const SizedBox(height: 2),
                      RichText(
                        text: TextSpan(
                          style:
                              textTheme.bodyMedium?.copyWith(color: textColor),
                          children: [
                            TextSpan(text: '№${ticket.ticket.id} от '),
                            TextSpan(
                              text: '${ticket.ticket.date} г.',
                              style: textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: textColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  '${ticket.ticket.price.toInt()} руб.',
                  style: textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Блок с машиной и описанием
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  ticket.ticket.car.imageAsset,
                  width: 95,
                  height: 60,
                  fit: BoxFit.cover,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${ticket.ticket.car.brand} ${ticket.ticket.car.model}',
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        '${ticket.ticket.car.engineDetails}, ${ticket.ticket.car.year}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Центр и кнопка
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ticket.ticket.serviceCenter.name,
                        style: textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: textColor,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.location_on,
                            size: 16,
                            color: Colors.blue,
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              '${ticket.ticket.serviceCenter.address}\n${ticket.ticket.serviceCenter.phone}',
                              style: textTheme.labelLarge
                                  ?.copyWith(fontWeight: FontWeight.w400),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  alignment: Alignment.center,
                  padding:
                      const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    color: Color(0xFF000000),
                  ),
                  child: Text(
                    ticket.completionStatus,
                    style: textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            if (withDetailsButton) ...[
              const SizedBox(height: 12),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.all(8),
                  side: const BorderSide(
                    color: Color(0xFF989AAB),
                  ),
                ),
                onPressed: onDetailsPressed,
                child: Text(
                  'Подробнее',
                  style: textTheme.titleSmall?.copyWith(color: textColor),
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}
