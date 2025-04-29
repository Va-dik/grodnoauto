import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key, required this.title});

  final String? title;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: title != null
          ? Text(
              title!,
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            )
          : null,
      centerTitle: true,
      leadingWidth: 100 + MediaQuery.sizeOf(context).width * 0.1,
      leading: CupertinoButton(
        padding: const EdgeInsets.only(left: 8),
        onPressed: () {
          if (Navigator.canPop(context)) {
            Navigator.pop(context);
          }
        },
        child: Row(
          spacing: 4,
          children: [
            const Icon(CupertinoIcons.back, color: Color(0xFF000000)),
            Text('Назад', style: Theme.of(context).textTheme.titleLarge),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size(1, 30);
}
