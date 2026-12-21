import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:grodno_sto/src/features/site_settings/presentation/widgets/site_settings_call_button.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    required this.title,
    this.showBackButton = true,
  });

  final String? title;
  final bool showBackButton;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: title != null
          ? Text(
              title!,
              style: Theme.of(context).textTheme.headlineMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            )
          : null,
      centerTitle: true,
      leadingWidth: 100 + MediaQuery.sizeOf(context).width * 0.1,
      automaticallyImplyLeading: false,
      actions: const [
        SiteSettingsCallButton(kind: SitePhoneKind.main, iconOnly: true),
      ],
      // Отступ под апп-баром на всех страницах: +6 к прежней высоте.
      bottom: const PreferredSize(
        preferredSize: Size.fromHeight(6),
        child: SizedBox(height: 6),
      ),
      leading: showBackButton
          ? CupertinoButton(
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
            )
          : null,
    );
  }

  @override
  // 30 — сам тулбар, +6 — отступ снизу (bottom выше).
  Size get preferredSize => const Size(1, 36);
}
