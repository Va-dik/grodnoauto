import 'package:flutter/material.dart';
import 'package:grodno_sto/src/features/select_service_station/presentation/widgets/service_station_card/service_station_card.dart';

class SelectServiceStationPage extends StatelessWidget {
  const SelectServiceStationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Доступные СТО'),
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: List.generate(
              10,
              (index) => ServiceStationCard(
                stationName: 'СТО ${index + 1}',
                address: 'Минск, ул. Ленина ${index + 1}',
                onPressed: (stationName) {},
              ),
            ),
          ),
        ),
      ),
    );
  }
}
