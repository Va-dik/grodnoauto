import 'package:flutter/material.dart';
import 'package:grodno_sto/src/features/catalog/data/models/car_model/car_card_model.dart';
import 'package:grodno_sto/src/features/catalog/presentation/widgets/car_card/car_card.dart';

final class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: Column(children: [
          ...List.generate(
            5,
            (index) => CarCard(
              carCardModel: const CarCardModel(
                imageUrl: 'assets/images/car_direction_left_4x.png',
                title: 'HAVAL F7',
                subtitle: 'ELITE',
                specs:
                    '2024 г, 1.5 л., 150 л.с., АКПП, Бензин, передний привод',
                price: 82610,
                monthlyPayment: 587,
                isAvailable: true,
                isPriceReduced: true,
              ),
              onReserve: () {
                // Handle reserve action
              },
              onDetails: () {
                // Handle details action
              },
            ),
          )
        ]),
      ),
    );
  }
}
