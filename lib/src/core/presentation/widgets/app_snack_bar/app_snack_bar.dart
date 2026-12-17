import 'package:flutter/material.dart';

class AppSnackBar extends SnackBar {
  AppSnackBar.success(
    String message, {
    super.key,
    super.duration = const Duration(seconds: 4),
    super.action,
  }) : super(
         content: _MessageContent(
           message: message,
           icon: Icons.check_circle_outline,
           foregroundColor: Colors.white,
         ),
         backgroundColor: const Color(0xFF168A52),
         behavior: SnackBarBehavior.floating,
         margin: const EdgeInsets.all(16),
         shape: const RoundedRectangleBorder(
           borderRadius: BorderRadius.all(Radius.circular(12)),
         ),
         elevation: 6,
       );

  AppSnackBar.error(
    String message, {
    super.key,
    super.duration = const Duration(seconds: 5),
    super.action,
  }) : super(
         content: _MessageContent(
           message: message,
           icon: Icons.error_outline,
           foregroundColor: Colors.white,
         ),
         backgroundColor: const Color(0xFFB3261E),
         behavior: SnackBarBehavior.floating,
         margin: const EdgeInsets.all(16),
         shape: const RoundedRectangleBorder(
           borderRadius: BorderRadius.all(Radius.circular(12)),
         ),
         elevation: 6,
       );

  AppSnackBar.warning(
    String message, {
    super.key,
    super.duration = const Duration(seconds: 4),
    super.action,
  }) : super(
         content: _MessageContent(
           message: message,
           icon: Icons.warning_amber_rounded,
           foregroundColor: Color(0xFF332500),
         ),
         backgroundColor: const Color(0xFFFFD166),
         behavior: SnackBarBehavior.floating,
         margin: const EdgeInsets.all(16),
         shape: const RoundedRectangleBorder(
           borderRadius: BorderRadius.all(Radius.circular(12)),
         ),
         elevation: 6,
       );

  AppSnackBar.custom({
    super.key,
    required String message,
    IconData icon = Icons.info_outline,
    Color backgroundColor = const Color(0xFF323232),
    Color foregroundColor = Colors.white,
    super.duration = const Duration(seconds: 4),
    super.action,
    SnackBarBehavior behavior = SnackBarBehavior.floating,
    EdgeInsetsGeometry margin = const EdgeInsets.all(16),
    ShapeBorder shape = const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(12)),
    ),
    double elevation = 6,
  }) : super(
         content: _MessageContent(
           message: message,
           icon: icon,
           foregroundColor: foregroundColor,
         ),
         backgroundColor: backgroundColor,
         behavior: behavior,
         margin: margin,
         shape: shape,
         elevation: elevation,
       );
}

class _MessageContent extends StatelessWidget {
  const _MessageContent({
    required this.message,
    required this.icon,
    required this.foregroundColor,
  });

  final String message;
  final IconData icon;
  final Color foregroundColor;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Icon(icon, color: foregroundColor),
      const SizedBox(width: 12),
      Expanded(
        child: Text(message, style: TextStyle(color: foregroundColor)),
      ),
    ],
  );
}
