import 'package:flutter/material.dart';

class BonusProgramRules extends StatelessWidget {
  const BonusProgramRules({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFEBF0FF),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        spacing: 4,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '5% за услуги СТО',
            style: textTheme.bodyMedium,
          ),
          Text(
            '10% за кузовной ремонт',
            style: textTheme.bodyMedium,
          ),
          Text(
            '1 балл за каждый 100 рублей в счете',
            style: textTheme.bodyMedium,
          ),
          Text(
            '10 баллов за первый заказ',
            style: textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
