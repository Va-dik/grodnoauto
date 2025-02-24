import 'package:flutter/material.dart';
import 'package:grodno_sto/src/features/main/data/models/news_model.dart';

class DetailsNewsPage extends StatelessWidget {
  final NewsModel newsModel;

  const DetailsNewsPage({super.key, required this.newsModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(newsModel.title),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (newsModel.imageUrl != null)
              GestureDetector(
                onTap: () => _openImage(context),
                child: Image.network(
                  newsModel.imageUrl!,
                  fit: BoxFit.fill,
                  filterQuality: FilterQuality.high,
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    newsModel.title,
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    newsModel.date,
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: Colors.grey),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    newsModel.description,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openImage(BuildContext context) {
    showDialog(
      barrierColor: Colors.black.withValues(alpha: 0.8),
      useSafeArea: false,
      barrierDismissible: true,
      context: context,
      builder: (context) => Stack(
        children: [
          InteractiveViewer(
            minScale: 0.5,
            maxScale: 4.0,
            child: Center(
              child: Image.network(
                newsModel.imageUrl!,
                fit: BoxFit.contain,
              ),
            ),
          ),
          Positioned(
            top: 60,
            left: 10,
            child: CloseButton(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
