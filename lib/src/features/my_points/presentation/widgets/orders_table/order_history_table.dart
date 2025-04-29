import 'package:flutter/material.dart';

class OrderHistoryTable extends StatelessWidget {
  const OrderHistoryTable({super.key});

  @override
  Widget build(BuildContext context) {
    const rows = [
      ['00.00.0000', 'номер заказа', '+10', '89'],
      ['00.00.0000', 'номер заказа', '-5', '79'],
      ['00.00.0000', 'номер заказа', '+22', '84'],
      ['00.00.0000', 'номер заказа', '+54', '62'],
      ['00.00.0000', 'номер заказа', '-55', '8'],
      ['00.00.0000', 'номер заказа', '+2', '63'],
      ['00.00.0000', 'номер заказа', '-1', '61'],
    ];

    return Table(
      columnWidths: const {
        0: FlexColumnWidth(2),
        1: FlexColumnWidth(2.3),
        2: FlexColumnWidth(2),
        3: FlexColumnWidth(1.3),
      },
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      border: const TableBorder(
        horizontalInside: BorderSide(color: Color(0xFFE0E0E0)),
      ),
      children: [
        TableRow(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                'Дата',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            Text(
              'Заказ',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            Text(
              'Списания',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            Text(
              'Остаток',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
          ],
        ),
        for (final row in rows)
          TableRow(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  row[0],
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              Text(row[1], style: Theme.of(context).textTheme.bodySmall),
              Text(
                row[2],
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: row[2].startsWith('+') ? Colors.green : Colors.red,
                    ),
              ),
              Text(
                row[3],
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      decoration: TextDecoration.underline,
                    ),
              ),
            ],
          ),
      ],
    );
  }
}
