import 'package:flutter/material.dart';

class MileageInfo extends StatelessWidget {
  final String? mileageDate;
  final String mileageValue;
  final String lastVisitDate;

  const MileageInfo({
    super.key,
    this.mileageDate,
    this.mileageValue = 'Не указан',
    this.lastVisitDate = 'Не указан',
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              mileageDate == null ? 'Пробег:' : 'Пробег на $mileageDate:',
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            Text(
              mileageValue == 'Не указан' ? mileageValue : '$mileageValue км',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Последний осмотр:',
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            Text(lastVisitDate, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ],
    );
  }
}
