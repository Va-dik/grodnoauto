import 'package:flutter/material.dart';

class ServiceCard extends StatelessWidget {
  final String date;
  final String price;
  final String address;
  final String reportNumber;
  final VoidCallback? onDownloadPressed;

  const ServiceCard({
    super.key,
    this.date = '00.00.0000 г',
    this.price = '000 руб.',
    this.address = 'г. Гродно, ул. Пушкина, д. 36',
    this.reportNumber = '0040282 -1',
    this.onDownloadPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      color: const Color(0xFFF4F4F4),
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(date, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(price,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 4),
            Text(address),
            const SizedBox(height: 8),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                padding: EdgeInsets.zero,
              ),
              onPressed: onDownloadPressed,
              child: Text(
                'Скачать отчет (Заказ наряд $reportNumber)',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(color: const Color(0xFFFFFFFF)),
              ),
            )
          ],
        ),
      ),
    );
  }
}
