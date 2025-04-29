import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:grodno_sto/src/features/create_new_application/presentation/pages/create_new_application_page.dart';
import 'package:grodno_sto/src/features/create_new_application_with_car/presentation/widgets/contact_info.dart';
import 'package:grodno_sto/src/features/create_new_application_with_car/presentation/widgets/media_uploader_container.dart';
import 'package:grodno_sto/src/features/create_new_application_with_car/presentation/widgets/problem_description_field.dart';
import 'package:grodno_sto/src/features/create_new_application_with_car/presentation/widgets/submit_button.dart';

part '../widgets/_vehicle_selector.dart';

class CreateNewApplicationWithCarPage extends StatelessWidget {
  const CreateNewApplicationWithCarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: null),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          spacing: 16,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Создать новую заявку',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const ContactInfo(),
            const _VehicleSelector(),
            const ProblemDescriptionField(
              hintText: 'Добавьте информацию о возникшей проблеме.',
            ),
            const MediaUploaderContainer(),
            const SubmitButton(),
          ],
        ),
      ),
    );
  }
}
