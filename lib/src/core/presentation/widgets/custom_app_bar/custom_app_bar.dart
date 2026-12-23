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

  // preferredSize без контекста: ширину берём из окна приложения.
  static bool get _isTablet {
    final view = WidgetsBinding.instance.platformDispatcher.views.first;
    return view.physicalSize.width / view.devicePixelRatio >= 600;
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.sizeOf(context).width >= 600;
    return AppBar(
      // На планшете апп-бар выше: сверху еле-еле отступ, на
      // телефоне пропорции аккуратнее. Телефон не трогаем.
      toolbarHeight: isTablet ? 38 : null, 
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
      // Отступ под апп-баром: на телефоне 6, на планшете 12.
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(isTablet ? 12 : 6),
        child: SizedBox(height: isTablet ? 12 : 6),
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
  // Телефон: 30 тулбар + 6 снизу. Планшет: 38 + 12.
  Size get preferredSize => Size(1, _isTablet ? 50 : 36); 
}
