import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/presentation/widgets/fullscreen_image_viewer/fullscreen_image_viewer.dart';

/// Общие правила адаптива телефон / планшет.
///
/// Планшетный режим — от ширины 600, как уже принято в приложении
/// (главная, каталог, карточки акций). Контент статей и детальных
/// страниц на планшете не растягивается на всю ширину: строка текста
/// во весь iPad читается плохо, а верхняя картинка фиксированной
/// высоты при cover обрезает текст на баннере сверху и снизу.
class AdaptiveLayout {
  const AdaptiveLayout._();

  static bool isTablet(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= 600;

  /// Максимальная ширина колонки контента на планшете.
  static const double contentMaxWidth = 840;

  /// Горизонтальный отступ страницы: на планшете шире телефонного.
  static double pagePadding(BuildContext context) =>
      isTablet(context) ? 24 : 16;
}

/// Центрирует контент и ограничивает его ширину на планшете.
/// На телефоне занимает всю доступную ширину, вид не меняется.
class AdaptiveContent extends StatelessWidget {
  const AdaptiveContent({
    super.key,
    required this.child,
    this.maxWidth = AdaptiveLayout.contentMaxWidth,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: child,
    ),
  );
}

/// Верхняя картинка страницы (акция, новость, страница сайта).
///
/// Высота задаётся пропорцией 2:1 от ширины колонки, а не фиксированными
/// 240 px: на телефоне баннер не обрезается сверху, на планшете не
/// превращается в узкую полоску с отрезанным текстом. Тап открывает
/// картинку на весь экран, как раньше.
class AdaptiveHeaderImage extends StatelessWidget {
  const AdaptiveHeaderImage({
    super.key,
    required this.imageUrl,
    this.aspectRatio = 2,
    this.borderRadius = BorderRadius.zero,
    this.openFullscreenOnTap = true,
  });

  final String imageUrl;
  final double aspectRatio;
  final BorderRadius borderRadius;
  final bool openFullscreenOnTap;

  @override
  Widget build(BuildContext context) {
    // Как на телефоне, и на планшете так же: на всю ширину по
    // своим пропорциям, картинка целиком, без обрезки.
    final networkImage = CachedNetworkImage(
          imageUrl: imageUrl,
          width: double.infinity,
          fit: BoxFit.fitWidth, 
          filterQuality: FilterQuality.high,
          placeholder: (_, _) => const SizedBox(
            height: 200,
            child: ColoredBox(
              color: Color(0xFFF4F4F4),
              child: Center(child: CircularProgressIndicator()),
            ),
          ),
          errorWidget: (_, _, _) => const SizedBox(
            height: 200,
            child: ColoredBox(
              color: Color(0xFFF4F4F4),
              child: Center(child: Icon(Icons.image_not_supported)),
            ),
          ),
    );
    final image = ClipRRect(
      borderRadius: borderRadius,
      child: networkImage, 
    );
    if (!openFullscreenOnTap) return image; 
    return FullscreenImageTap(
      imageProvider: CachedNetworkImageProvider(imageUrl),
      child: image,
    );
  }
}

/// Та же пропорция для локальных картинок (ассеты главной, брендов).
class AdaptiveAssetImage extends StatelessWidget {
  const AdaptiveAssetImage({
    super.key,
    required this.assetPath,
    this.aspectRatio = 2,
    this.fit = BoxFit.cover,
    this.borderRadius = BorderRadius.zero,
  });

  final String assetPath;
  final double aspectRatio;
  final BoxFit fit;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: borderRadius,
    child: AspectRatio(
      aspectRatio: aspectRatio,
      child: Image.asset(
        assetPath,
        width: double.infinity,
        height: double.infinity,
        fit: fit,
      ),
    ),
  );
}
