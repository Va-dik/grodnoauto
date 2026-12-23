import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/presentation/utils/app_link_handler.dart';
import 'package:grodno_sto/src/features/catalog/domain/entities/catalog_product.dart';
import 'package:grodno_sto/src/features/catalog/presentation/widgets/photo_carousel/photo_carousel.dart';
import 'package:grodno_sto/src/features/product/presentation/pages/product_details_page.dart';
part 'package:grodno_sto/src/features/catalog/presentation/widgets/catalog_car_card/status_badge.dart';

final class CatalogCarCard extends StatelessWidget {
  final CatalogProduct product;

  const CatalogCarCard({super.key, required this.product});

  String get _specs => product.characteristics.join(', ');

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: const EdgeInsets.all(0),
      onPressed: () => _openProduct(context),
      child: Container(
        // В планшетной сетке карточка на всю ячейку (364 - margin),
        // высота по контенту, без пустоты между фото и названием.
        height: MediaQuery.sizeOf(context).width >= 700 ? 348 : null, 
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 10), 
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFF989AAB)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MediaQuery.sizeOf(context).width >= 700
              ? MainAxisSize.max
              : MainAxisSize.min,
          children: [
            Stack( 
              children: [
                SizedBox(
                  height: 200, 
                  child: product.imageUrls.isEmpty
                      ? Image.asset(
                          'assets/images/car_direction_left_4x.png',
                          fit: BoxFit.contain,
                          width: double.infinity,
                          errorBuilder: (_, _, _) => const Center(
                            child: Icon(
                              Icons.image_not_supported_outlined,
                              size: 40,
                            ),
                          ),
                        )
                      : PhotoCarouselWidget(images: product.imageUrls),
                ),
                if (product.isAvailable ||
                    product.isPriceReduced ||
                    product.metkas.isNotEmpty)
                  Positioned(
                    top: 8,
                    left: 8,
                    right: 8,
                    child: Wrap(
                      spacing: 4,
                      runSpacing: 4,
                      children: _badges().take(5).toList(),
                    ), 
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // На планшете название в одну строку с
                  // многоточием: карточки в ряду одинаковые
                  // и без пустоты под коротким названием.
                  SizedBox(
                    height:
                        MediaQuery.sizeOf(context).width >= 700 ? 32 : null,
                    child: Text(
                      product.name,
                      maxLines:
                          MediaQuery.sizeOf(context).width >= 700 ? 1 : 2, 
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.headlineLarge
                          ?.copyWith(height: 1),
                    ),
                  ),
                  Row( 
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          _specs.isEmpty ? product.categoryName ?? '' : _specs,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(height: 1.2),
                        ),
                      ),
                      Flexible(child: _ProductPrice(product: product)),
                    ],
                  ),
                ],
              ),
            ),
          ], 
        ),
      ),
    );
  }

  /// Бейджи поверх фото: не больше пяти (см. take в build), ширина
  /// ограничена Positioned справа — длинное имя метки перенесётся,
  /// а не уедет за карточку.
  List<Widget> _badges() => [
    if (product.isAvailable)
      const _StatusBadge(
        text: 'в наличии',
        backgroundColor: Color(0xFF00B56A),
      ),
    if (product.isPriceReduced)
      const _StatusBadge(
        text: 'цена снижена',
        backgroundColor: Color(0xFFF04840),
      ), 
    // Дедуп синтетических бейджей с метками бэка: «ВЫГОДНАЯ ЦЕНА» —
    // та же «цена снижена», метка «в наличии» дублирует isAvailable.
    for (final metka in product.metkas.where((metka) {
      final name = metka.name.trim().toLowerCase();
      if (product.isAvailable && name == 'в наличии') return false;
      if (product.isPriceReduced &&
          (name.contains('снижен') || name == 'выгодная цена')) {
        return false;
      }
      return true;
    }))
      _StatusBadge(
        text: metka.name,
        backgroundColor: _colorFromApi(
          metka.colorBackground,
          fallback: const Color(0xFF333333),
        ),
        textColor: _colorFromApi(
          metka.colorText,
          fallback: Colors.white,
        ),
      ), 
  ];

  Future<void> _openProduct(BuildContext context) async {
    final promoUrl = product.promoUrl?.trim();
    if (promoUrl != null && promoUrl.isNotEmpty) {
      await const AppLinkHandler().open(context, promoUrl);
      return;
    }

    await Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => ProductDetailsPage(slug: product.slug),
      ),
    );
  }
}

Color _colorFromApi(String? value, {required Color fallback}) {
  final hex = value?.trim().replaceFirst(RegExp(r'^#'), '');
  if (hex == null || hex.length != 6) return fallback;

  final rgb = int.tryParse(hex, radix: 16);
  return rgb == null ? fallback : Color(0xFF000000 | rgb);
}

class _ProductPrice extends StatelessWidget {
  const _ProductPrice({required this.product});

  final CatalogProduct product;

  @override
  Widget build(BuildContext context) {
    final baseStyle = Theme.of(context).textTheme.headlineLarge;
    final currentPrice = product.price == null
        ? 'Цена по запросу'
        : '${product.price!.toStringAsFixed(0)} руб.';

    if (!product.isPriceReduced || product.originalPrice == null) {
      return Text(
        currentPrice,
        style: baseStyle,
        maxLines: 2,
        textAlign: TextAlign.end,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          currentPrice,
          style: baseStyle?.copyWith(color: const Color(0xFFFF493F)),
          maxLines: 2,
          textAlign: TextAlign.end,
        ),
        Text(
          '${product.originalPrice!.toStringAsFixed(0)} руб.',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: Colors.grey,
            decoration: TextDecoration.lineThrough,
          ),
        ),
      ],
    );
  }
}
