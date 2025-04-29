import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:grodno_sto/src/features/apeal_history/data/models/appeal_history_model.dart';
import 'package:grodno_sto/src/features/apeal_history/presentation/widgets/ask_question_bottom_sheet.dart';

part '../widgets/_message_card.dart';

class AppealHistoryPage extends StatelessWidget {
  const AppealHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: const CustomAppBar(title: null),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Заголовок
            Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 4),
              child: Text(
                'История обращения',
                style: textTheme.headlineLarge,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 0),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'к заявке №45678 от ',
                      style: textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF989AAB),
                      ),
                    ),
                    TextSpan(
                      text: '00.00.0000 г.',
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF989AAB),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Кнопка "Задать вопрос"
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(0),
                  backgroundColor: const Color(0xFF295EFF),
                ),
                onPressed: () => showModalBottomSheet(
                    backgroundColor: Colors.white,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(32),
                      ),
                    ),
                    context: context,
                    builder: (context) => const AskQuestionBottomSheet()),
                child: Text(
                  'Задать вопрос',
                  style: textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            // Сообщение оператора 1
            const Padding(
              padding: EdgeInsets.only(top: 16),
              child: _MessageCard(
                message: MessageModel(
                  sender: 'Оператор ГродноАвтоСервис',
                  messageText:
                      'Полная замена колодок, дисков и жидкости займёт около 3-4 часов. Можем записать вас на завтра с утра - к обеду машина будет готова. После замены первые 200-300 км лучше не тормозить резко, чтобы колодки притёрлись',
                  date: '00.00.0000 00:00',
                  isOperator: true,
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Сообщение клиента
            const _MessageCard(
              message: MessageModel(
                sender: 'ФИО КЛИЕНТА',
                messageText:
                    'Понятно. А сколько времени займёт ремонт, если нужно менять всё?',
                date: '00.00.0000 00:00',
                isOperator: false,
              ),
            ),
            const SizedBox(height: 24),
            // Сообщение оператора 2
            const _MessageCard(
              message: MessageModel(
                sender: 'Оператор ГродноАвтоСервис',
                messageText:
                    'Здравствуйте! По вашему описанию возможны: Износ колодок/дисков, Воздух в системе или низкий уровень тормозной жидкости.\n\n'
                    'Диагностика – 20–60 BYN. Замена колодок (все оси) – 100–250 BYN (материал + работа). Замена дисков (если нужно) – 200–500 BYN (все оси). Замена тормозной жидкости – 30–80 BYN.\n\n'
                    'Итого: Если нужно только колодки + жидкость – ~130–330 BYN. Если ещё и диски – от 400 BYN.\n\n'
                    'Рекомендуем проверить как можно скорее – неисправные тормоза опасны. Запишем вас?',
                date: '00.00.0000 00:00',
                isOperator: true,
              ),
            ),
            const SizedBox(height: 32),
            // Информация о заявке
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: '№45678 от ',
                      style: textTheme.bodyMedium,
                    ),
                    TextSpan(
                      text: '00.00.0000 г.',
                      style: textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Text(
              'В последнее время, когда я торможу, слышится неприятный скрипящий звук. Кроме того, я заметил, что тормоза стали работать хуже – нужно больше времени и усилий, чтобы остановить машину. Педаль тормоза стала мягче, и приходится нажимать на нее глубже, чем обычно. Хотел бы проверить тормозную систему, чтобы понять, в чем дело. Также хотелось бы проверить уровень тормозной жидкости и при необходимости заменить ее. Очень хочется быть уверенным, что тормоза работают как следует.',
              style: textTheme.titleSmall?.copyWith(height: 1.2),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 24),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  'assets/images/haval.png',
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
