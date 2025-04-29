import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/data/models/brand_model/brand_model.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';

class BrandDetailsPage extends StatelessWidget {
  const BrandDetailsPage({super.key, required this.brand});
  final BrandModel brand;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: const CustomAppBar(title: null),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 200,
            decoration: BoxDecoration(
              image: DecorationImage(
                // image: NetworkImage(brand.imageUrl),
                image: AssetImage(brand.imageUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(brand.name, style: textTheme.headlineLarge),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
