import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/data/models/brand_model/brand_model.dart';
import 'package:grodno_sto/src/core/presentation/widgets/brand_card/brand_card.dart';
import 'package:grodno_sto/src/core/presentation/widgets/carousel_widget/carousel_widget.dart';
import 'package:grodno_sto/src/core/presentation/widgets/navigation_widget/app_logo/app_logo.dart';
import 'package:grodno_sto/src/features/main/data/models/news_model.dart';
import 'package:grodno_sto/src/features/main/presentation/widgets/actions_panel/actions_panel.dart';
import 'package:grodno_sto/src/features/main/presentation/widgets/actions_panel/image_button/image_button.dart';
import 'package:grodno_sto/src/features/main/presentation/widgets/banners/service_request_banner/service_request_banner.dart';
import 'package:grodno_sto/src/features/main/presentation/widgets/promotion_card/promotion_card.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final containerWidth = screenHeight * 0.2;
    final containerHeight = screenHeight * 0.09;
    final textTheme = Theme.of(context).textTheme;

    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxIsScrolled) => [
        SliverAppBar(
          expandedHeight: screenHeight * 0.24,
          floating: false,
          centerTitle: true,
          flexibleSpace: const FlexibleSpaceBar(
            background: AppLogo(),
          ),
        ),
      ],
      body: SingleChildScrollView(
        child: Column(
          spacing: 12,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ServiceRequestBanner(onPressed: () {}),
            ),
            CarouselWidget(
              items: List.generate(
                6,
                (index) => BrandCard(
                  brand: BrandModel(
                    name: 'Jac ${index + 1}',
                    modelsAmount: 5,
                    imageUrl: 'assets/images/brand_image.png',
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ActionsPanel(
                containerWidth: containerWidth,
                containerHeight: containerHeight,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Text(
                'Акции',
                style: textTheme.headlineLarge
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            CarouselWidget(
              items: List.generate(
                6,
                (index) => PromotionCard(
                  promotionModel: PromotionModel(
                    title: 'News ${index + 1}',
                    description: 'Description ${index + 1}',
                    date: DateTime.now().toString(),
                    imageUrl: 'assets/images/brand_image.png',
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Автоцентр полного цикла',
                    style: textTheme.headlineLarge
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  Text(
                    'все услуги для вашего автомобиля',
                    style: textTheme.headlineSmall
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Image.asset('assets/images/main_services_image.png'),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 16, left: 16, right: 16),
              child: Image.asset('assets/images/services_container_image.png'),
            ),
          ],
        ),
      ),
    );
  }
}
