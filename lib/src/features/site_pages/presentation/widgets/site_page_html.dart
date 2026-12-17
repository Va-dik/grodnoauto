import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:grodno_sto/src/core/presentation/widgets/fullscreen_image_viewer/fullscreen_image_viewer.dart';
import 'package:grodno_sto/src/features/site_pages/presentation/widgets/site_page_utils.dart';

class SitePageHtml extends StatelessWidget {
  const SitePageHtml({
    super.key,
    required this.html,
    required this.onTapUrl,
    this.color,
  });

  final String html;
  final Color? color;
  final Future<bool> Function(String url) onTapUrl;

  String _normalizeHtml(String value) {
    final unescaped = value.replaceAllMapped(
      RegExp(r'&lt;/?[a-zA-Z][^&]*?&gt;'),
      (match) =>
          match.group(0)!.replaceAll('&lt;', '<').replaceAll('&gt;', '>'),
    );
    // В живых блоках встречаются markdown-ссылки вида [7791](tel: 7791):
    // без преобразования пользователь видит сырой текст, звонка нет.
    return unescaped.replaceAllMapped(
      RegExp(r'\[([^\]]+)\]\((tel:|mailto:)\s*([^)]+)\)'),
      (match) =>
          '<a href="${match.group(2)}${match.group(3)!.trim()}">'
          '${match.group(1)}</a>',
    );
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    child: HtmlWidget(
      _normalizeHtml(html),
      textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
        height: 1.45,
        color: color ?? Theme.of(context).colorScheme.onSurface,
      ),
      onTapUrl: onTapUrl,
      onTapImage: (metadata) {
        if (metadata.sources.isEmpty) return;
        final imageUrl = const SitePageUrlResolver().resolveImage(
          metadata.sources.first.url,
        );
        if (imageUrl != null) {
          FullscreenImageTap.show(
            context,
            CachedNetworkImageProvider(imageUrl),
          );
        }
      },
      customStylesBuilder: (element) {
        if (RegExp(r'^h[1-6]$').hasMatch(element.localName ?? '')) {
          return {
            'font-family': 'WixMadeforDisplay',
            'font-size': '18px',
            'font-weight': '700',
            'margin': '12px 0 8px',
          };
        }
        if (element.localName == 'p') return {'margin': '0 0 12px'};
        return null;
      },
    ),
  );
}
