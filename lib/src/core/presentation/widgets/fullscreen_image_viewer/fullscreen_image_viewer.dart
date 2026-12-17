import 'package:flutter/material.dart';

class FullscreenImageTap extends StatelessWidget {
  const FullscreenImageTap({
    super.key,
    required this.imageProvider,
    required this.child,
  });

  final ImageProvider<Object> imageProvider;
  final Widget child;

  @override
  Widget build(BuildContext context) => GestureDetector(
    behavior: HitTestBehavior.opaque,
    onTap: () => show(context, imageProvider),
    child: child,
  );

  static Future<void> show(
    BuildContext context,
    ImageProvider<Object> imageProvider,
  ) => showDialog<void>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.9),
    useSafeArea: false,
    barrierDismissible: true,
    builder: (dialogContext) => Material(
      color: Colors.transparent,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => Navigator.of(dialogContext).pop(),
        child: Stack(
          fit: StackFit.expand,
          children: [
            InteractiveViewer(
              minScale: 0.5,
              maxScale: 4,
              child: Center(
                child: GestureDetector(
                  onTap: () {},
                  child: Image(
                    image: imageProvider,
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) => const Icon(
                      Icons.broken_image_outlined,
                      color: Colors.white,
                      size: 48,
                    ),
                  ),
                ),
              ),
            ),
            const Positioned(
              top: 0,
              left: 0,
              child: SafeArea(child: CloseButton(color: Colors.white)),
            ),
          ],
        ),
      ),
    ),
  );
}
