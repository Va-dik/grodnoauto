import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/presentation/widgets/brand_card/brand_card.dart';
import 'package:grodno_sto/src/core/presentation/widgets/carousel_widget/carousel_widget.dart';
import 'package:grodno_sto/src/features/main/data/models/news_model.dart';
import 'package:grodno_sto/src/features/main/presentation/widgets/news_card/news_card.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, left: 10, right: 10),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Бренды',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.w500),
            ),
            CarouselWidget(
              items: List.generate(
                  6, (index) => BrandCard(brandName: 'Brand ${index + 1}')),
            ),
            Text(
              'Новости',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.w500),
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
