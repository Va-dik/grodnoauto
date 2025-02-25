import 'package:flutter/material.dart';

class CarouselWidget extends StatelessWidget {
  const CarouselWidget({super.key, required this.items, this.spacing = 16});
  final List<Widget> items;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: spacing),
        child: Row(spacing: spacing, children: items),
      ),
    );
  }
}
