import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ImageButton extends StatelessWidget {
  const ImageButton({
    super.key,
    required this.containerWidth,
    required this.containerHeight,
    required this.positionedRight,
    required this.title,
    required this.imagePath,
    required this.onPressed,
  });

  final double containerWidth;
  final double containerHeight;
  final double positionedRight;
  final String title;
  final String imagePath;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: const EdgeInsets.only(top: 24),
      onPressed: onPressed,
      child: SizedBox(
        width: double.infinity,
        height: containerHeight,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF4F4F4),
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.bottomCenter,
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(
                title,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            Positioned(
              top: -containerHeight * 0.2,
              right: -containerWidth * positionedRight,
              child: Image.asset(imagePath, width: containerWidth * 0.65),
            ),
          ],
        ),
      ),
    );
  }
}
