import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:grodno_sto/src/features/apeal_history/presentation/pages/appeal_history_page.dart';
import 'package:grodno_sto/src/features/create_new_application/presentation/pages/create_new_application_page.dart';
import 'package:grodno_sto/src/features/create_new_application_with_car/presentation/pages/create_new_application_with_car_page.dart';

part '../widgets/_ticket_card.dart';

class RequestRepairEstimatePage extends StatelessWidget {
  const RequestRepairEstimatePage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: const CustomAppBar(title: null),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 16, left: 16),
              child: Text(
                'Запрос оценки ремонта',
                style: textTheme.headlineLarge,
              ),
            ),
            Text(
              'Заполните форму, чтобы получить профессиональную оценку стоимости ремонта вашего автомобиля. Опишите проблему, с которой вы столкнулись, приложите фото и видео повреждений или неисправностей. Это поможет нам увидеть суть проблемы и дать наиболее точную оценку.',
              style: textTheme.titleSmall,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CreateNewApplicationWithCarPage(),
                ),
              ),
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(0)),
              child: Text(
                'Создать заявку на оценку',
                style: textTheme.headlineSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 16),
            const _TicketCard(),
            const SizedBox(height: 16),
            const _TicketCard(
              message:
                  'Полная замена колодок, дисков и жидкости займёт около 3–4 часов. Можем записать вас на завтра с утра – к обеду машина будет готова. После замены первые 200–300 км лучше не тормозить резко, чтобы колодки притёрлись.',
            ),
            const SizedBox(height: 24),
            Text(
              'Как происходит оценка',
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Анализ информации: Техники тщательно изучат описание проблемы, фото и видео.\n'
              'Оценка стоимости: Мы проведем анализ и оценку необходимых ремонтных работ.\n'
              'Сообщение клиенту: В течение 24 часов после отправки заявки мы свяжемся с вами через телефон или электронную почту.\n\n'
              'Мы предоставим подробную информацию о необходимых действиях и стоимости ремонта, чтобы вы могли принять обоснованное решение.',
              style: textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
