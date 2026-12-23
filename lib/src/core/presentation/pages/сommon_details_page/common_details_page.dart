import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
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
        padding: EdgeInsets.symmetric(
          horizontal: AdaptiveLayout.pagePadding(context),
          vertical: 16,
        ),
        child: AdaptiveContent(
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
              AdaptiveAssetImage(
                assetPath: data.imageUrl as String,
                borderRadius: BorderRadius.circular(8),
              ),
          ],
          ),
        ),
      ),
    );
  }
}
