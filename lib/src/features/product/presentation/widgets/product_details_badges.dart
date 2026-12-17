import 'package:flutter/material.dart';
import 'package:grodno_sto/src/features/product/domain/entities/product_details.dart';

class ProductDetailsBadges extends StatelessWidget {
  const ProductDetailsBadges({required this.product, super.key});

  final ProductDetails product;

  @override
  Widget build(BuildContext context) {
    final badges = <Widget>[
      if (product.isAvailable)
        const _ProductBadge(text: 'в наличии', color: Color(0xFF00B56A)),
      if (product.isPriceReduced)
        const _ProductBadge(text: 'цена снижена', color: Color(0xFFF04840)),
      // Дедуп синтетических бейджей с метками бэка («ВЫГОДНАЯ ЦЕНА» =
      // «цена снижена», метка «в наличии» дублирует isAvailable).
      ...product.metkas.where((metka) {
        final name = metka.name.trim().toLowerCase();
        if (product.isAvailable && name == 'в наличии') return false;
        if (product.isPriceReduced &&
            (name.contains('снижен') || name == 'выгодная цена')) {
          return false;
        }
        return true;
      })
          .map(
        (metka) => _ProductBadge(
          text: metka.name,
          color: _colorFromApi(
            metka.colorBackground,
            fallback: const Color(0xFF333333),
          ),
          textColor: _colorFromApi(metka.colorText, fallback: Colors.white),
        ),
      ),
    ];

    // Не больше пяти бейджей и ограниченная ширина: при многих метках
    // колонка не должна вылезать за фото, длинное имя — с ellipsis.
    final visible = badges.take(5).toList();
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 240),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var index = 0; index < visible.length; index++) ...[
            if (index > 0) const SizedBox(height: 4),
            visible[index],
          ],
        ],
      ),
    );
  }
}

class _ProductBadge extends StatelessWidget {
  const _ProductBadge({
    required this.text,
    required this.color,
    this.textColor = Colors.white,
  });

  final String text;
  final Color color;
  final Color textColor;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(4),
    ),
    child: Text(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(color: textColor, fontSize: 12),
    ),
  );
}

Color _colorFromApi(String? value, {required Color fallback}) {
  final hex = value?.trim().replaceFirst(RegExp(r'^#'), '');
  if (hex == null || hex.length != 6) return fallback;

  final rgb = int.tryParse(hex, radix: 16);
  return rgb == null ? fallback : Color(0xFF000000 | rgb);
}
