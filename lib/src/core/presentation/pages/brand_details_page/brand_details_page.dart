import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/data/models/brand_model/brand_model.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';

class BrandDetailsPage extends StatelessWidget {
  const BrandDetailsPage({super.key, required this.brand});
  final BrandModel brand;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: const CustomAppBar(title: null),
      body: SingleChildScrollView(
        child: AdaptiveContent(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AdaptiveAssetImage(assetPath: brand.imageUrl),
              Padding(
                padding: EdgeInsets.all(AdaptiveLayout.pagePadding(context)),
                child: Text(brand.name, style: textTheme.headlineLarge),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
