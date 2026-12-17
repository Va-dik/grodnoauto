import 'package:flutter/material.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/order.dart';
import 'package:grodno_sto/src/features/my_applications/presentation/widgets/history_ticket_card.dart';

class TicketHistorySection extends StatelessWidget {
  final List<Order> historyTickets;
  final ValueChanged<Order>? onTicketTap;

  const TicketHistorySection({
    super.key,
    required this.historyTickets,
    this.onTicketTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('История', style: textTheme.bodyLarge),
        const SizedBox(height: 4),
        ...historyTickets.map(
          (ticket) => HistoryTicketCard(
            order: ticket,
            onTap: onTicketTap == null ? null : () => onTicketTap!(ticket),
          ),
        ),
      ],
    );
  }
}
