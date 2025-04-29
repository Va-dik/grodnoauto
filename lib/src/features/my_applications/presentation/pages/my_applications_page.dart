import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/data/models/car_model/car_model.dart';
import 'package:grodno_sto/src/core/data/models/service_center/service_center_model.dart';
import 'package:grodno_sto/src/core/data/models/ticket_models/active_ticket_model.dart';
import 'package:grodno_sto/src/core/data/models/ticket_models/history_ticket_model.dart';
import 'package:grodno_sto/src/core/data/models/ticket_models/ticket_model.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:grodno_sto/src/features/apeal_history/presentation/pages/appeal_history_page.dart';
import 'package:grodno_sto/src/features/my_applications/presentation/widgets/active_ticket_card.dart';
import 'package:grodno_sto/src/features/my_applications/presentation/widgets/history_ticket_section.dart';

class MyApplicationPage extends StatelessWidget {
  const MyApplicationPage({super.key});

  @override
  Widget build(BuildContext context) {
    List<ActiveTicketModel> getActiveTickets() {
      const havalCar = CarModel(
        brand: 'HAVAL',
        model: 'JOLION 1.5T 4WD',
        imageAsset: 'assets/images/haval.png',
        engineDetails: '1499 см.куб. бензин, 150 л.с. GW4B15D',
        year: '2024',
      );

      const serviceCenter = ServiceCenterModel(
        name: 'Haval центр',
        address: 'г. Гродно, пр-кт. Космонавтов, 68',
        phone: '+375 (00) 000-00-00',
      );

      return [
        const ActiveTicketModel(
          ticket: TicketModel(
              id: '45678',
              title: 'Техническое обслуживание',
              date: '15.10.2024',
              price: 82610,
              car: havalCar,
              serviceCenter: serviceCenter),
          completionStatus: 'Статус заявки',
        ),
        const ActiveTicketModel(
          ticket: TicketModel(
            id: '45679',
            title: 'Замена масла',
            date: '20.11.2024',
            price: 35400,
            car: havalCar,
            serviceCenter: serviceCenter,
          ),
          completionStatus: 'Статус заявки',
        ),
      ];
    }

    List<HistoryTicketModel> getHistoryTickets() {
      const havalCar = CarModel(
        brand: 'HAVAL',
        model: 'JOLION 1.5T 4WD',
        imageAsset: 'assets/images/haval.png',
        engineDetails: '1499 см.куб. бензин, 150 л.с. GW4B15D',
        year: '2024',
      );

      return [
        const HistoryTicketModel(
          id: '45670',
          title: 'Покупка автомобиля',
          date: '2023, 5, 10',
          price: 82610,
          car: havalCar,
        ),
        const HistoryTicketModel(
          id: '45671',
          title: 'Запись на СТО',
          date: '2023, 6, 15',
          price: 42300,
          car: havalCar,
        ),
      ];
    }

    final activeTickets = getActiveTickets();
    final historyTickets = getHistoryTickets();

    return Scaffold(
      appBar: const CustomAppBar(title: null),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Мои заявки',
                  style: Theme.of(context).textTheme.headlineLarge),
              const SizedBox(height: 16),
              // Активные заявки
              ...activeTickets.asMap().entries.map((entry) {
                final index = entry.key;
                final ticket = entry.value;
                return ActiveTicketCard(
                  ticket: ticket,
                  withDetailsButton: index == 1,
                  onDetailsPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AppealHistoryPage(),
                    ),
                  ),
                );
              }),

              const SizedBox(height: 16),

              // Секция истории
              TicketHistorySection(historyTickets: historyTickets),
            ],
          ),
        ),
      ),
    );
  }
}
