import 'package:flutter/material.dart';
import 'package:grodno_sto/src/features/catalog/data/models/car_model/car_card_model.dart';
import 'package:grodno_sto/src/features/catalog/presentation/widgets/photo_carousel/photo_carousel.dart';
part 'package:grodno_sto/src/features/catalog/presentation/widgets/car_card/status_badge.dart';

class CarCard extends StatelessWidget {
  final CarCardModel carCardModel;
  final VoidCallback onReserve;
  final VoidCallback onDetails;

  const CarCard({
    super.key,
    required this.carCardModel,
    required this.onReserve,
    required this.onDetails,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF989AAB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            children: [
              const SizedBox(
                height: 200,
                child: PhotoCarouselWidget(
                  images: [
                    'https://random.imagecdn.app/300/150',
                    'https://random.imagecdn.app/400/250',
                    'https://random.imagecdn.app/300/200',
                    'https://random.imagecdn.app/350/200',
                    'https://random.imagecdn.app/500/300'
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (carCardModel.isAvailable)
                    const _StatusBadge(
                      text: 'в наличии',
                      backgroundColor: Color(0xFF00AE5D),
                    ),
                  if (carCardModel.isPriceReduced)
                    const Padding(
                      padding: EdgeInsets.only(top: 8.0),
                      child: _StatusBadge(
                        text: 'цена снижена',
                        backgroundColor: Color(0xFFF04840),
                      ),
                    ),
                ],
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  carCardModel.title,
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  carCardModel.subtitle,
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  carCardModel.specs,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Text(
                      '${carCardModel.price.toStringAsFixed(0)} руб.',
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    const Icon(Icons.info),
                    const SizedBox(width: 4),
                    Text(
                      'в кредит от\n${carCardModel.monthlyPayment.toStringAsFixed(0)} руб./мес.',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        height: 1.1,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  spacing: 4,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 3,
                      child: ElevatedButton(
                        onPressed: onReserve,
                        child: Text(
                          'Зарезервировать',
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(color: Colors.white),
                        ),
                      ),
                    ),
                    Flexible(
                      flex: 2,
                      child: TextButton.icon(
                        style: TextButton.styleFrom(padding: EdgeInsets.zero),
                        onPressed: onDetails,
                        label: const Icon(Icons.arrow_forward_ios_rounded),
                        icon: Text(
                          'Подробности',
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(color: const Color(0xFF989AAB)),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
