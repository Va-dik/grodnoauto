import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';

class ProfileNavigatiomButton extends StatelessWidget {
  const ProfileNavigatiomButton({
    super.key,
    required this.name,
    required this.onPressed,
    this.count = 0,
  });

  final String name;
  final void Function() onPressed;
  final int count;

  @override
  Widget build(BuildContext context) {
    final isTablet = AdaptiveLayout.isTablet(context);
    return CupertinoButton(
      // На планшете пункты просторнее, как на телефоне.
      padding: EdgeInsets.symmetric(vertical: isTablet ? 10 : 0), 
      onPressed: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            name,
            style: Theme.of(context).textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          if (count > 0) ...[
            const SizedBox(width: 8),
            Container(
              constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: const Color(0xFFE53935),
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: Text(
                count > 99 ? '99+' : '$count',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
