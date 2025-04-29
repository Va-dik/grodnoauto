import 'package:flutter/material.dart';

class CarSpecsTable extends StatefulWidget {
  const CarSpecsTable({super.key});

  @override
  State<CarSpecsTable> createState() => _CarDataTileState();
}

class _CarDataTileState extends State<CarSpecsTable> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> characteristics = [
      {'title': 'Характеристика', 'value': 'Значение'},
      {'title': 'Характеристика', 'value': 'Значение'},
      {'title': 'Характеристика', 'value': 'Значение'},
      {'title': 'Характеристика', 'value': 'Значение'},
      {'title': 'Характеристика', 'value': 'Значение'},
    ];

    return ExpansionTile(
      backgroundColor: const Color(0xFFF4F4F4),
      collapsedBackgroundColor: const Color(0xFFF4F4F4),
      title: Text(
        'Данные об автомобиле',
        style: Theme.of(context)
            .textTheme
            .headlineSmall
            ?.copyWith(fontWeight: FontWeight.w400),
      ),
      // Смена иконки при раскрытии
      trailing: Icon(
        _isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
        color: Colors.black,
      ),
      dense: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
      collapsedShape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
      onExpansionChanged: (bool expanded) {
        setState(() {
          _isExpanded = expanded;
        });
      },
      children: characteristics.asMap().entries.map((entry) {
        final index = entry.key;
        final item = entry.value;
        final bool isEvenRow = index % 2 == 0;

        return Container(
          color: isEvenRow ? const Color(0xFFFFFFFF) : const Color(0xFFF4F4F4),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                item['title'] ?? '',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              Text(
                item['value'] ?? '',
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
