import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/presentation/widgets/fullscreen_image_viewer/fullscreen_image_viewer.dart';

/// Единая система адаптива телефон / планшет / большие экраны.
///
/// Брейкпоинты — классы ширины окна Material 3: compact < 600
/// (телефоны), medium 600–839 (iPad mini, складные, Split View),
/// expanded 840–1199 (iPad 11"/13" в портрете), large >= 1200
/// (iPad в ландшафте, десктоп). Считаем по ширине ОКНА, а не
/// устройства: Split View и поворот меняют ширину, и раскладка
/// следует за ней автоматически через MediaQuery.
enum AppScreenSize { compact, medium, expanded, large }

class AdaptiveLayout {
  const AdaptiveLayout._();

  static AppScreenSize screenSizeOf(BuildContext context) =>
      screenSizeForWidth(MediaQuery.sizeOf(context).width);

  static AppScreenSize screenSizeForWidth(double width) {
    if (width < 600) return AppScreenSize.compact;
    if (width < 840) return AppScreenSize.medium;
    if (width < 1200) return AppScreenSize.expanded;
    return AppScreenSize.large;
  }

  /// Планшетный режим — от ширины 600 (compact по Material 3).
  static bool isTablet(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= 600;

  /// Для PreferredSizeWidget.preferredSize, где BuildContext нет.
  /// Берём окно приложения (FlutterView), а не «устройство»: размер
  /// окна обновляется при повороте и Split View. Единственное место
  /// с этим обходом — апп-бары используют его, а не копируют.
  static bool isTabletFromWindow() {
    final view = WidgetsBinding.instance.platformDispatcher.views.first;
    return view.physicalSize.width / view.devicePixelRatio >= 600;
  }

  /// Масштаб типографики темы. Телефонные ступени сохранены один в
  /// один (вёрстка телефона не меняется). На планшете — плавный рост
  /// 1.0 → 1.35 без ступенек: старые значения 1.1/1.2/1.3/1.4/1.6
  /// давали скачок текста на границах 700/800/900/1050 и гигантский
  /// шрифт в ландшафте. Крупный текст на планшете теперь добирается
  /// раскладкой (колонки, отступы), а не только масштабом шрифта.
  static double textScaleFactor(double width) {
    if (width < 400) return 0.8;
    if (width < 500) return 0.9;
    if (width < 600) return 1;
    final scale = 1.0 + (width - 600) / 2000;
    return scale > 1.35 ? 1.35 : scale;
  }

  /// Максимальная ширина колонки контента (статьи, списки, главная).
  static const double contentMaxWidth = 840;

  /// Колонка форм (вход, заявки, запись на СТО): поля ввода не должны
  /// растягиваться на 1366 px — читать и попадать пальцем неудобно.
  static const double formMaxWidth = 560;

  /// Ширина нижних шторок и диалогов на больших экранах.
  static const double sheetMaxWidth = 640;
  static const double dialogMaxWidth = 480;

  /// Нижняя навигация: на планшете центрируется, а не размазывается.
  static const double bottomBarMaxWidth = 720;

  /// Максимальная ширина ячейки каталога: из неё считается число
  /// колонок (2 на medium, 3 на expanded, 4 на large).
  static const double catalogCardMaxExtent = 420;

  /// Горизонтальный отступ страницы по классу экрана.
  static double pagePadding(BuildContext context) =>
      switch (screenSizeOf(context)) {
        AppScreenSize.compact => 16,
        AppScreenSize.medium => 24,
        AppScreenSize.expanded => 32,
        AppScreenSize.large => 32,
      };

  /// Ограничение showModalBottomSheet: на телефоне (ширина < 640)
  /// не действует, на планшете шторка центрируется колонкой.
  static BoxConstraints get sheetConstraints =>
      const BoxConstraints(maxWidth: sheetMaxWidth);
}

/// Короткий доступ к адаптиву из build: context.adaptive(...).
extension AdaptiveContext on BuildContext {
  AppScreenSize get screenSize => AdaptiveLayout.screenSizeOf(this);

  bool get isTablet => AdaptiveLayout.isTablet(this);

  /// Значение по классу экрана с каскадным фолбэком:
  /// large → expanded → medium → compact.
  T adaptive<T>({required T compact, T? medium, T? expanded, T? large}) =>
      switch (screenSize) {
        AppScreenSize.compact => compact,
        AppScreenSize.medium => medium ?? compact,
        AppScreenSize.expanded => expanded ?? medium ?? compact,
        AppScreenSize.large => large ?? expanded ?? medium ?? compact,
      };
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
