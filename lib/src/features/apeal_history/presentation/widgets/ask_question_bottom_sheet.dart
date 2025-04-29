import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:grodno_sto/src/features/create_new_application_with_car/presentation/widgets/problem_description_field.dart';

class AskQuestionBottomSheet extends StatelessWidget {
  const AskQuestionBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 12,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              Text('Задать вопрос', style: textTheme.headlineSmall),
              Text.rich(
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
            ],
          ),
          const ProblemDescriptionField(
            hintText: 'Напишите свой вопрос',
            useBorder: false,
          ),
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(12),
                  ),
                  onPressed: () {},
                  child: Text(
                    'Отправить',
                    style:
                        textTheme.headlineSmall?.copyWith(color: Colors.white),
                  ),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(12),
                ),
                onPressed: () => FilePicker.platform.pickFiles(),
                child: const Icon(
                  Icons.add_photo_alternate_outlined,
                  size: 25,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16)
        ],
      ),
    );
  }
}
