part of '../pages/request_repair_estimate_page.dart';

class _TicketCard extends StatelessWidget {
  const _TicketCard({this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      elevation: 4,
      color: const Color(0xFFF4F4F4),
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Color(0xFF989AAB)),
        borderRadius: BorderRadius.circular(8),
      ),
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Название тикета',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              spacing: 4,
              children: [
                Text('№45678 от',
                    style: textTheme.titleLarge
                        ?.copyWith(fontWeight: FontWeight.w400)),
                Text(
                  '00.00.0000 г.',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Image.asset('assets/images/haval.png', width: 80),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'HAVAL JOLION 1.5T 4WD',
                        style: textTheme.headlineSmall,
                      ),
                      Text(
                        '1 499 см.куб. бензин, 150 л.с. GW4B15D',
                        style: textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w400, height: 1.3),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (message != null) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  color: Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Сообщение оператора или клиента',
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      message!,
                      style: textTheme.bodyMedium,
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(
                          '00.00.0000 00:00',
                          style: textTheme.bodySmall?.copyWith(
                            color: const Color(0xFF989AAB),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 16),
            Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(8)),
                color: message != null
                    ? const Color(0xFF295EFF)
                    : const Color(0xFF000000),
              ),
              child: Text(
                'Статус заявки',
                style: textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 3),
            OutlinedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppealHistoryPage(),
                ),
              ),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.all(10),
                side: const BorderSide(color: Color(0xFF989AAB)),
              ),
              child: Text(
                'Подробнее',
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
