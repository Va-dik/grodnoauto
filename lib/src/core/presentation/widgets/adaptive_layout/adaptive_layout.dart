import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/presentation/widgets/fullscreen_image_viewer/fullscreen_image_viewer.dart';

/// Единые правила адаптации интерфейса к доступной ширине окна.
///
/// Решения принимаются по constraints/ширине окна, а не по модели
/// устройства: это корректно работает при повороте, split-screen и
/// изменении размера окна на поддерживаемых платформах.
abstract final class AdaptiveLayout {
  static const double compactBreakpoint = 600;
  static const double catalogGridBreakpoint = 720;
  static const double expandedBreakpoint = 900;

  static const double contentMaxWidth = 840;
  static const double detailContentMaxWidth = 1040;
  static const double applicationMaxWidth = 1200;
  static const double profileMaxWidth = 760;

  static bool isTablet(BuildContext context) =>
      isTabletWidth(MediaQuery.sizeOf(context).width);

  static bool isTabletWidth(double width) => width >= compactBreakpoint;

  static bool isExpanded(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= expandedBreakpoint;

  static bool usesCatalogGrid(BuildContext context) =>
      usesCatalogGridWidth(MediaQuery.sizeOf(context).width);

  static bool usesCatalogGridWidth(double width) =>
      width >= catalogGridBreakpoint;

  /// Небольшая коррекция размера текста для ширины окна.
  ///
  /// Базовый масштаб 1.0 соответствует ширине 390 logical px.
  /// Масштаб растёт плавно и ограничен 1.10, чтобы на планшете текст
  /// оставался читаемым, но не становился непропорционально большим.
  /// Системный MediaQuery.textScaler при этом не переопределяется.
  static double textScaleFactorForWidth(double width) {
    const referenceWidth = 390.0;
    const maxScaleWidth = 900.0;
    const minScale = 0.96;
    const maxScale = 1.10;

    final scale =
        1 + ((width - referenceWidth) / (maxScaleWidth - referenceWidth)) * 0.10;

    return scale.clamp(minScale, maxScale).toDouble();
  }

  static double pagePadding(BuildContext context) =>
      pagePaddingForWidth(MediaQuery.sizeOf(context).width);

  static double pagePaddingForWidth(double width) {
    if (width >= expandedBreakpoint) return 32;
    if (width >= compactBreakpoint) return 24;
    return 16;
  }

  /// Число колонок, при котором карточка не становится уже minItemWidth.
  static int gridColumnCount(
    double availableWidth, {
    double minItemWidth = 280,
    double spacing = 12,
    double horizontalPadding = 0,
    int maxColumns = 4,
  }) {
    final contentWidth = (availableWidth - horizontalPadding * 2)
        .clamp(0.0, double.infinity);
    final count = ((contentWidth + spacing) / (minItemWidth + spacing)).floor();

    return count.clamp(1, maxColumns).toInt();
  }

  /// Ширина карточки бренда. Количество брендов не влияет на её размер:
  /// лишние карточки доступны горизонтальной прокруткой.
  static double brandCardWidth(double availableWidth) {
    if (availableWidth < compactBreakpoint) return 172;

    final padding = pagePaddingForWidth(availableWidth);
    return ((availableWidth - padding * 2 - 16) / 3)
        .clamp(180.0, 260.0)
        .toDouble();
  }
}

/// Центрирует контент и ограничивает его ширину на больших экранах.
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

/// Адаптивное изображение шапки: сохраняет изображение целиком,
/// не растягивая его до фиксированной высоты и не обрезая текст на баннере.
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
    final image = ClipRRect(
      borderRadius: borderRadius,
      child: AspectRatio(
        aspectRatio: aspectRatio,
        child: CachedNetworkImage(
          imageUrl: imageUrl,
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.contain,
          filterQuality: FilterQuality.high,
          placeholder: (_, _) => const ColoredBox(
            color: Color(0xFFF4F4F4),
            child: Center(child: CircularProgressIndicator()),
          ),
          errorWidget: (_, _, _) => const ColoredBox(
            color: Color(0xFFF4F4F4),
            child: Center(child: Icon(Icons.image_not_supported)),
          ),
        ),
      ),
    );

    if (!openFullscreenOnTap) return image;

    return FullscreenImageTap(
      imageProvider: CachedNetworkImageProvider(imageUrl),
      child: image,
    );
  }
}

/// Та же пропорция для локальных изображений.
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
