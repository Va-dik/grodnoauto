import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/data/models/ticket_models/history_ticket_model.dart';

class HistoryTicketCard extends StatelessWidget {
  final HistoryTicketModel historyTicket;
  final VoidCallback? onTap;

  const HistoryTicketCard({
    super.key,
    required this.historyTicket,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final cardColor = Colors.grey.shade100;
    final textColor = Colors.black.withOpacity(0.4);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          color: cardColor,
          border: Border.all(
            color: const Color(0xFF989AAB),
          ),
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          historyTicket.title,
                          style: textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: textColor,
                          ),
                        ),
                        const SizedBox(height: 2),
                        RichText(
                          text: TextSpan(
                            style: textTheme.bodyMedium
                                ?.copyWith(color: textColor),
                            children: [
                              TextSpan(text: '№${historyTicket.id} от '),
                              TextSpan(
                                text: '${historyTicket.date} г.',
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
                    '${historyTicket.price} руб.',
                    style: textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: textColor,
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
                    historyTicket.car.imageAsset,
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
                          '${historyTicket.car.brand} ${historyTicket.car.model}',
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(
                                  color: textColor,
                                  fontWeight: FontWeight.w700),
                        ),
                        Text(
                          '${historyTicket.car.engineDetails}, ${historyTicket.car.year}',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: textColor),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
