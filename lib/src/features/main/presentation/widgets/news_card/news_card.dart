import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:grodno_sto/src/features/main/data/models/news_model.dart';
import 'package:grodno_sto/src/features/main/presentation/pages/deatails_news_page/details_news_page.dart';

class NewsCard extends StatelessWidget {
  final NewsModel newsModel;

  const NewsCard({super.key, required this.newsModel});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 16),
      child: CupertinoButton(
        padding: EdgeInsets.zero,
        onPressed: () async => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailsNewsPage(newsModel: newsModel),
          ),
        ),
        child: SizedBox(
          width: 350,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (newsModel.imageUrl != null)
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(4),
                  ),
                  child: Image.network(
                    newsModel.imageUrl!,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: 180,
                  ),
                ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      newsModel.title,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      overflow: TextOverflow.ellipsis,
                      maxLines: 3,
                      newsModel.description,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      newsModel.date,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
