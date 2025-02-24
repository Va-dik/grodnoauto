import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/presentation/pages/brand_details_page/brand_details_page.dart';

class BrandCard extends StatelessWidget {
  const BrandCard({super.key, required this.brandName});
  final String brandName;

  @override
  Widget build(BuildContext context) {
    final double containerSize = 110;

    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: () async => await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => BrandDetailsPage(brandName: brandName),
        ),
      ),
      child: Container(
        alignment: Alignment.bottomCenter,
        width: containerSize,
        height: containerSize,
        margin: EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          image: DecorationImage(
            // Brand Link
            image: NetworkImage('https://random.imagecdn.app/100/100'),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          width: containerSize,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color.fromRGBO(0, 0, 0, 0.5),
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(8)),
          ),
          child: Text(
            brandName,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              letterSpacing: 1.5,
            ),
          ),
        ),
      ),
    );
  }
}
