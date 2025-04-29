import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/data/models/brand_model/brand_model.dart';
import 'package:grodno_sto/src/core/presentation/pages/brand_details_page/brand_details_page.dart';

class BrandCard extends StatelessWidget {
  const BrandCard({super.key, required this.brand});

  final BrandModel brand;

  @override
  Widget build(BuildContext context) {
    const double containerSize = 100;

    return CupertinoButton(
      padding: EdgeInsets.zero,
      sizeStyle: CupertinoButtonSize.small,
      onPressed: null,
      // () async => await Navigator.push(
      //   context,
      //   MaterialPageRoute(
      //     builder: (context) => BrandDetailsPage(brand: brand),
      //   ),
      // ),
      child: Container(
        alignment: Alignment.bottomLeft,
        width: containerSize,
        height: containerSize,
        padding: const EdgeInsets.only(left: 6, bottom: 8),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          image: DecorationImage(
            // Brand Link
            // image: NetworkImage(
            //     brand.imageUrl,),
            image: AssetImage(brand.imageUrl),
            fit: BoxFit.contain,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              brand.name,
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(color: Colors.white, letterSpacing: 1.2),
            ),
            Text(
              '${brand.modelsAmount} моделей',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: const Color(0xFFBDBDBF)),
            ),
          ],
        ),
      ),
    );
  }
}
