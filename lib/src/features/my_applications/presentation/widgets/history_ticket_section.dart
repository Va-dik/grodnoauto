import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/data/models/ticket_models/history_ticket_model.dart';
import 'package:grodno_sto/src/features/my_applications/presentation/widgets/history_ticket_card.dart';

class TicketHistorySection extends StatelessWidget {
  final List<HistoryTicketModel> historyTickets;

  const TicketHistorySection({
    super.key,
    required this.historyTickets,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'История',
          style: textTheme.bodyLarge,
        ),
        const SizedBox(height: 4),
        ...historyTickets
            .map((ticket) => HistoryTicketCard(historyTicket: ticket)),
      ],
    );
  }
}
