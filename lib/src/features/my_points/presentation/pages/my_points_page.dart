import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:grodno_sto/src/features/my_points/presentation/widgets/bonus_program/bonus_program_description.dart';
import 'package:grodno_sto/src/features/my_points/presentation/widgets/bonus_program/bonus_program_rules.dart';
import 'package:grodno_sto/src/features/my_points/presentation/widgets/orders_table/order_history_table.dart';

class MyPointsPage extends StatelessWidget {
  const MyPointsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: const CustomAppBar(title: null),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          spacing: 12,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Мои баллы', style: textTheme.headlineLarge),
            Row(
              spacing: 8,
              children: [
                Text(
                  '34',
                  style: textTheme.displayMedium?.copyWith(
                    color: const Color(0xFF295EFF),
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  'баллов доступно\nдля списания',
                  style: textTheme.titleMedium
                      ?.copyWith(height: 1.3, fontWeight: FontWeight.w400),
                ),
              ],
            ),
            Text(
              'Получите больше бонусных баллов:',
              style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            const BonusProgramRules(),
            Text(
              'История за последний месяц',
              style:
                  textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const OrderHistoryTable(),
            const BonusProgramDescription(),
          ],
        ),
      ),
    );
  }
}
