import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:grodno_sto/src/features/catalog/presentation/widgets/photo_carousel/photo_carousel.dart';
import 'package:grodno_sto/src/features/garage/presentation/widgets/action_button.dart';
import 'package:grodno_sto/src/features/garage/presentation/widgets/car_specs_table.dart';
import 'package:grodno_sto/src/features/garage/presentation/widgets/info_banner.dart';
import 'package:grodno_sto/src/features/garage/presentation/widgets/mileage_info.dart';
import 'package:grodno_sto/src/features/garage/presentation/widgets/service_history.dart';

class DetailsAboutCarPage extends StatelessWidget {
  const DetailsAboutCarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: const CustomAppBar(title: null),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        child: SingleChildScrollView(
          child: Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('HAVAL JOLION 1.5T 4WD', style: textTheme.headlineLarge),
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
              const InfoBanner(
                message: 'Запчасти для вашего автомобиля доставлены на СТО',
              ),
              const MileageInfo(),
              const CarSpecsTable(),
              Text('История посещений СТО', style: textTheme.headlineSmall),
              const ServiceHistory(),
              Row(
                spacing: 12,
                children: [
                  Expanded(
                    flex: 7,
                    child: ActionButton(
                      onPressed: () {},
                      icon: Icons.edit,
                      text: 'Редактировать описание',
                    ),
                  ),
                  Expanded(
                    flex: 6,
                    child: ActionButton(
                      onPressed: () {},
                      icon: Icons.delete,
                      text: 'Запрос на удаление',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
