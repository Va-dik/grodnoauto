part of '../pages/appeal_history_page.dart';

class _MessageCard extends StatelessWidget {
  final _MessageModel message;

  const _MessageCard({super.key, required this.message});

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
                if (message.date.isNotEmpty) ...[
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
              ],
            ),
          )
        : Container(
            padding: const EdgeInsets.only(
              top: 8,
              left: 16,
              right: 16,
              bottom: 8,
            ),
            child: Column(
              spacing: 8,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  message.sender,
                  textAlign: TextAlign.right,
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  message.messageText,
                  style: textTheme.titleSmall?.copyWith(height: 1.2),
                ),
                if (message.date.isNotEmpty)
                  Text(
                    message.date,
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
