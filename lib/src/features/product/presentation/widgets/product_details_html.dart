import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';

class ProductDetailsHtml extends StatelessWidget {
  const ProductDetailsHtml({
    required this.html,
    required this.onTapUrl,
    super.key,
  });

  final String html;
  final Future<bool> Function(String url) onTapUrl;

  @override
  Widget build(BuildContext context) => HtmlWidget(
    html,
    textStyle: Theme.of(context).textTheme.bodyMedium,
    onTapUrl: onTapUrl,
    customWidgetBuilder: (element) {
      if (element.localName != 'ul' || !element.classes.contains('stripes')) {
        return null;
      }

      final labels = element.children
          .map((child) => child.text.trim())
          .where((label) => label.isNotEmpty)
          .toList(growable: false);

      return Wrap(
        spacing: 6,
        runSpacing: 6,
        children: [
          for (final label in labels)
            Container(
              padding: const EdgeInsets.fromLTRB(11, 5, 11, 7),
              decoration: BoxDecoration(
                color: const Color(0xFFF0F4F8),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  height: 19 / 13,
                ),
              ),
            ),
        ],
      );
    },
  );
}
