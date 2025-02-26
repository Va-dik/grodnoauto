import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/presentation/widgets/brand_card/brand_card.dart';
import 'package:grodno_sto/src/core/presentation/widgets/carousel_widget/carousel_widget.dart';
import 'package:grodno_sto/src/core/presentation/widgets/navigation_widget/app_logo/app_logo.dart';
import 'package:grodno_sto/src/features/main/data/models/news_model.dart';
import 'package:grodno_sto/src/features/main/presentation/widgets/banners/service_request_banner/service_request_banner.dart';
import 'package:grodno_sto/src/features/main/presentation/widgets/news_card/news_card.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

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
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ServiceRequestBanner(
              onPressed: () {},
            ),
            CarouselWidget(
              items: List.generate(
                  6, (index) => BrandCard(brandName: 'Brand ${index + 1}')),
            ),
            CarouselWidget(
              items: List.generate(
                6,
                (index) => NewsCard(
                  newsModel: NewsModel(
                    title: 'News ${index + 1}',
                    description: 'Description ${index + 1}',
                    date: DateTime.now().toString(),
                    imageUrl: 'https://random.imagecdn.app/300/150',
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
