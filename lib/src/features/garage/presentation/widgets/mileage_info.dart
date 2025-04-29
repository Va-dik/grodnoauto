import 'package:flutter/material.dart';

class MileageInfo extends StatelessWidget {
  final String mileageDate;
  final String mileageValue;
  final String lastVisitDate;

  const MileageInfo({
    super.key,
    this.mileageDate = '00.00.0000',
    this.mileageValue = '00 000',
    this.lastVisitDate = '00.00.0000',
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
              'Пробег на $mileageDate:',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            Text(
              '$mileageValue км',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Последний визит на СТО:',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            Text(
              lastVisitDate,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ],
    );
  }
}
