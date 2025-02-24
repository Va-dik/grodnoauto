import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/presentation/widgets/brand_card/brand_card.dart';

final class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 20,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.5,
      ),
      itemBuilder: (context, index) => BrandCard(
        brandName: 'Product ${index + 1}',
      ),
    );
  }
}
