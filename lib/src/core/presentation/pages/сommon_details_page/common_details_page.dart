import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';

class CommonDetailsPage extends StatelessWidget {
  const CommonDetailsPage({super.key, required this.data});
  final dynamic data;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: const CustomAppBar(title: null),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          spacing: 16,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              data.title,
              style: textTheme.headlineLarge,
            ),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                data.date,
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Text(
              data.description,
              style: textTheme.titleSmall,
            ),
            if (data.imageUrl != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  data.imageUrl,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
