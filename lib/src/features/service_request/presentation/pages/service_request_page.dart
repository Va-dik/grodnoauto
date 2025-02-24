import 'package:flutter/material.dart';
import 'package:grodno_sto/src/features/select_service_station/presentation/widgets/service_station_card/service_station_card.dart';

class ServiceRequestPage extends StatefulWidget {
  const ServiceRequestPage({super.key});

  @override
  State<ServiceRequestPage> createState() => _ServiceRequestPageState();
}

class _ServiceRequestPageState extends State<ServiceRequestPage> {
  String selectedStation = 'Выберите сервисный центр';
  final ExpansionTileController _expansionTileController =
      ExpansionTileController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Заявка на обслуживание'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          spacing: 16,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 0.2,
              margin: EdgeInsets.zero,
              child: ExpansionTile(
                controller: _expansionTileController,
                shape: const Border(),
                title: Text(selectedStation),
                children: [
                  ServiceStationCard(
                    stationName: 'СТО 1',
                    address: 'ул. Победы, 1',
                    onPressed: (String stationName) => setState(() {
                      selectedStation = stationName;
                      _expansionTileController.collapse();
                    }),
                  ),
                  ServiceStationCard(
                    stationName: 'СТО 2',
                    address: 'ул. Советская, 15',
                    onPressed: (String stationName) => setState(() {
                      selectedStation = stationName;
                      _expansionTileController.collapse();
                    }),
                  ),
                ],
              ),
            ),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Марка автомобиля',
                border: OutlineInputBorder(),
              ),
            ),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Модель автомобиля',
                border: OutlineInputBorder(),
              ),
            ),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Государственный номер',
                border: OutlineInputBorder(),
              ),
            ),
            const TextField(
              decoration: InputDecoration(
                labelText: 'VIN номер',
                border: OutlineInputBorder(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: ElevatedButton(
                onPressed: () {
                  // Handle form submission
                },
                child: const Text('Отправить заявку'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
