import 'package:flutter/material.dart';
import 'package:grodno_sto/src/features/garage/presentation/widgets/service_card.dart';

class ServiceHistory extends StatelessWidget {
  const ServiceHistory({super.key, this.itemCount = 3});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        itemCount,
        (_) => ServiceCard(onDownloadPressed: () {}),
      ),
    );
  }
}
