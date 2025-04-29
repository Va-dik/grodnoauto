part of '../pages/appeal_history_page.dart';

class _MessageCard extends StatelessWidget {
  final MessageModel message;

  const _MessageCard({required this.message});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return message.isOperator
        ? Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF4F4F4),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  message.sender,
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  message.messageText,
                  style: textTheme.titleSmall?.copyWith(height: 1.2),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.bottomRight,
                  child: Text(
                    message.date,
                    style: textTheme.titleSmall?.copyWith(
                      color: const Color(0xFF989AAB),
                    ),
                  ),
                ),
              ],
            ),
          )
        : Container(
            padding:
                const EdgeInsets.only(top: 8, left: 16, right: 16, bottom: 8),
            child: Column(
              spacing: 8,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'ФИО КЛИЕНТА',
                  textAlign: TextAlign.right,
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'Понятно. А сколько времени займёт ремонт, если нужно менять всё?',
                  style: textTheme.titleSmall?.copyWith(height: 1.2),
                ),
                Text(
                  '00.00.0000 00:00',
                  textAlign: TextAlign.right,
                  style: textTheme.titleSmall?.copyWith(
                    color: const Color(0xFF989AAB),
                  ),
                ),
              ],
            ),
          );
  }
}
