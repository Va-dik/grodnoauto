import 'package:flutter/material.dart';

class CarSpecsTable extends StatefulWidget {
  const CarSpecsTable({super.key, required this.specifications});

  final List<(String, String)> specifications;

  @override
  State<CarSpecsTable> createState() => _CarSpecsTableState();
}

class _CarSpecsTableState extends State<CarSpecsTable> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      backgroundColor: const Color(0xFFF4F4F4),
      collapsedBackgroundColor: const Color(0xFFF4F4F4),
      title: Text(
        'Данные об автомобиле',
        style: Theme.of(context).textTheme.headlineSmall
            ?.copyWith(fontWeight: FontWeight.w400),
      ),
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
      onExpansionChanged: (expanded) => setState(() => _isExpanded = expanded),
      children: widget.specifications.isEmpty
          ? [
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text('Дополнительные данные не указаны.'),
              ),
            ]
          : widget.specifications.indexed.map((entry) {
              final (index, spec) = entry;
              return Container(
                color: index.isEven ? Colors.white : const Color(0xFFF4F4F4),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        spec.$1,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        spec.$2,
                        textAlign: TextAlign.end,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
    );
  }
}
