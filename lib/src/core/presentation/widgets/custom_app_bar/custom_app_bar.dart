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

  // Размер AppBar должен совпадать с фактической высотой toolbar + bottom.
  // Единая высота также избавляет Scaffold от вычислений по глобальному view.
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 6);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: kToolbarHeight,
      title: title == null
          ? null
          : Text(
              title!,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
      centerTitle: true,
      leadingWidth: 100,
      automaticallyImplyLeading: false,
      actions: const [
        SiteSettingsCallButton(kind: SitePhoneKind.main, iconOnly: true),
      ],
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
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(CupertinoIcons.back, color: Color(0xFF000000)),
                  const SizedBox(width: 4),
                  Text(
                    'Назад',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ),
            )
          : null,
    );
  }
}
