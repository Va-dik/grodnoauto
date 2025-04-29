import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:grodno_sto/src/features/catalog/data/models/car_model/car_card_model.dart';
import 'package:grodno_sto/src/features/catalog/presentation/pages/catalog_details_page.dart';
import 'package:grodno_sto/src/features/catalog/presentation/widgets/photo_carousel/photo_carousel.dart';
part 'package:grodno_sto/src/features/catalog/presentation/widgets/catalog_car_card/status_badge.dart';

final class CatalogCarCard extends StatelessWidget {
  final CarCardModel carCardModel;

  const CatalogCarCard({super.key, required this.carCardModel});

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: const EdgeInsets.all(0),
      onPressed: () => Navigator.push(context,
          MaterialPageRoute(builder: (context) => CatalogDetailsPage())),
      child: Container(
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
                      'https://images.pexels.com/photos/170811/pexels-photo-170811.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2',
                      'https://images.pexels.com/photos/170811/pexels-photo-170811.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2',
                      'https://images.pexels.com/photos/170811/pexels-photo-170811.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2',
                      'https://images.pexels.com/photos/170811/pexels-photo-170811.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2',
                      'https://images.pexels.com/photos/170811/pexels-photo-170811.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2',
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
                    carCardModel.title + carCardModel.subtitle,
                    style: Theme.of(context)
                        .textTheme
                        .headlineLarge
                        ?.copyWith(height: 1),
                  ),
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          carCardModel.specs,
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(height: 1.2),
                        ),
                      ),
                      Text(
                        '${carCardModel.price.toStringAsFixed(0)} руб.',
                        style: Theme.of(context).textTheme.headlineLarge,
                      ),
                    ],
                  ),
                  // Row(
                  //   children: [
                  // const Spacer(),
                  // const Icon(Icons.info),
                  // const SizedBox(width: 4),
                  // Text(
                  //   'в кредит от\n${carCardModel.monthlyPayment.toStringAsFixed(0)} руб./мес.',
                  //   style: const TextStyle(
                  //     fontSize: 16,
                  //     fontWeight: FontWeight.bold,
                  //     height: 1.1,
                  //   ),
                  // ),
                  //   ],
                  // ),
                  // const SizedBox(height: 20),
                  // Row(
                  //   spacing: 4,
                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //   children: [
                  //     Expanded(
                  //       flex: 3,
                  //       child: ElevatedButton(
                  //         onPressed: onReserve,
                  //         child: Text(
                  //           'Зарезервировать',
                  //           style: Theme.of(context)
                  //               .textTheme
                  //               .headlineSmall
                  //               ?.copyWith(color: Colors.white),
                  //         ),
                  //       ),
                  //     ),
                  //     Flexible(
                  //       flex: 2,
                  //       child: TextButton.icon(
                  //         style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  //         onPressed: onDetails,
                  //         label: const Icon(Icons.arrow_forward_ios_rounded),
                  //         icon: Text(
                  //           'Подробности',
                  //           style: Theme.of(context)
                  //               .textTheme
                  //               .titleSmall
                  //               ?.copyWith(color: const Color(0xFF989AAB)),
                  //         ),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
