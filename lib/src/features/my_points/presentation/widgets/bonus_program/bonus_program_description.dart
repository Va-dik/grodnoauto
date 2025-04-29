import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BonusProgramDescription extends StatelessWidget {
  const BonusProgramDescription({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F4F4),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Программа бонусных баллов',
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(
            'Накапливайте бонусные баллы с каждой покупкой и экономьте на услугах для вашего автомобиля!',
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          Text(
            'Как накапливать бонусные баллы:',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(
            'Каждая покупка в нашем автосервисе приносит вам бонусы. За каждый потраченный рубль вы получаете 5% в виде бонусных баллов на свой счет. Бонусные баллы автоматически начисляются на вашу учетную запись сразу после завершения оплаты.',
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          Text(
            'Используйте накопленные бонусы для оплаты различных услуг:',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(
            'Прохождение техобслуживания (ТО): Регулировка, диагностика и прочие работы с вашей машиной.\nРемонт: Мелкий и крупный ремонт всех систем автомобиля.\nДополнительные услуги: Замена шин, мойка автомобиля, диагностика и другие.',
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          Row(
            spacing: 4,
            children: [
              Text(
                'Бонусная программа',
                style: textTheme.titleMedium,
              ),
              CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: () {},
                child: Text(
                  'ГродноАвтоСервис.pdf',
                  style: textTheme.bodyMedium?.copyWith(
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
