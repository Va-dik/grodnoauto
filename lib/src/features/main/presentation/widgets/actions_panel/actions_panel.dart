import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:grodno_sto/src/features/main/presentation/widgets/actions_panel/image_button/image_button.dart';

class ActionsPanel extends StatelessWidget {
  const ActionsPanel({
    super.key,
    required this.containerWidth,
    required this.containerHeight,
  });

  final double containerWidth;
  final double containerHeight;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      spacing: 8,
      children: [
        CupertinoButton(
          color: const Color(0xFFF4F4F4),
          padding: EdgeInsets.zero,
          child: SizedBox(
            width: containerWidth * 0.48,
            height: containerHeight,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  CupertinoIcons.square_grid_2x2,
                  size: 45,
                  color: Color(0xFF000000),
                ),
                Text(
                  'Сервисы',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                )
              ],
            ),
          ),
          onPressed: () {},
        ),
        Expanded(
          child: ImageButton(
            title: 'Новые автомобили',
            imagePath: 'assets/images/haval.png',
            containerWidth: containerWidth,
            containerHeight: containerHeight,
            positionedRight: 0.05,
            onPressed: () {},
          ),
        ),
        Expanded(
          child: ImageButton(
            title: 'Авто с пробегом',
            imagePath: 'assets/images/toyota_camry.png',
            containerWidth: containerWidth,
            containerHeight: containerHeight,
            positionedRight: 0.01,
            onPressed: () {},
          ),
        )
      ],
    );
  }
}
