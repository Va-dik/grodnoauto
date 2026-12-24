import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/features/services/presentation/pages/service_appointment_page.dart';

class EmptyGarage extends StatelessWidget {
  const EmptyGarage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return AdaptiveContent(
      child: SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Ваш гараж', style: textTheme.headlineLarge),
          const SizedBox(height: 20),
          Image.asset(
            'assets/images/garage_cover.png',
            height: 160,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 16),
          Text(
            'Гараж от ГродноАвтоСервис — возможность владельцам авто вести сервисную книгу, отслеживать посещения на СТО и получать эксклюзивные скидки!',
            style: textTheme.bodyLarge,
          ),
          const SizedBox(height: 20),
          Text(
            'Ваш автомобиль появится здесь после первого посещения.',
            style: textTheme.bodyLarge,
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 50,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1D1D1D),
                padding: EdgeInsets.zero,
                minimumSize: const Size.fromHeight(50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () => Navigator.push<void>(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => const ServiceAppointmentPage(),
                ),
              ),
              child: Text(
                'Записаться на СТО',
                textAlign: TextAlign.center,
                maxLines: 1,
                style: textTheme.titleMedium?.copyWith(
                  color: const Color.fromRGBO(255, 255, 255, 1),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    ));
  }
}
