import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/presentation/utils/app_link_handler.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:grodno_sto/src/core/presentation/widgets/fullscreen_image_viewer/fullscreen_image_viewer.dart';
import 'package:grodno_sto/src/features/info/domain/entities/info_item.dart';
import 'package:grodno_sto/src/features/info/presentation/bloc/info_bloc.dart';
import 'package:grodno_sto/src/features/site_pages/presentation/widgets/constructor_blocks_section.dart';

class InfoItemDetailsPage extends StatelessWidget {
  const InfoItemDetailsPage({super.key, required this.slug});

  final String slug;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: const CustomAppBar(title: null),
    body: BlocBuilder<InfoBloc, InfoState>(
      builder: (context, state) => state.when(
        initial: () => const Center(child: CircularProgressIndicator()),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (message) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(message, textAlign: TextAlign.center),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () => context.read<InfoBloc>().add(
                    InfoEvent.loadInfoItem(slug),
                  ),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Повторить'),
                ),
              ],
            ),
          ),
        ),
        listLoaded: (_) => const Center(child: CircularProgressIndicator()),
        itemLoaded: (item) {
          final imageUrl = _imageUrl(item.image);
          // Блоки конструктора статьи: на сайте они выводятся
          // вместо description, блоки рубрики — после статьи.
          return FutureBuilder(
            future: loadArticleConstructorBlocks(slug),
            builder: (context, blocksSnapshot) {
              final articleBlocks =
                  blocksSnapshot.data?.blocks ?? const [];
              final rubricBlocks =
                  blocksSnapshot.data?.rubricBlocks ?? const [];
              return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (imageUrl != null)
                  FullscreenImageTap(
                    imageProvider: CachedNetworkImageProvider(imageUrl),
                    child: CachedNetworkImage(
                      imageUrl: imageUrl,
                      height: 240,
                      fit: BoxFit.cover,
                      placeholder: (_, _) => const SizedBox(
                        height: 240,
                        child: Center(child: CircularProgressIndicator()),
                      ),
                      errorWidget: (_, _, _) => const SizedBox(
                        height: 180,
                        child: Center(child: Icon(Icons.image_not_supported)),
                      ),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        style: Theme.of(context).textTheme.headlineLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item.type == InfoItemType.discount
                            ? 'Акция'
                            : 'Новость',
                        style: Theme.of(context).textTheme.bodySmall
                            ?.copyWith(color: Colors.grey),
                      ),
                      if (item.createdAt != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          _formatDate(item.createdAt!),
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: Colors.grey),
                        ),
                      ],
                      if (articleBlocks.isEmpty &&
                          item.description?.isNotEmpty == true) ...[
                        const SizedBox(height: 16),
                        HtmlWidget(
                          _normalizeHtml(item.description!),
                          textStyle: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                height: 1.45,
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                          onTapImage: (imageMetadata) {
                            if (imageMetadata.sources.isEmpty) return;
                            final imageUrl = _imageUrl(
                              imageMetadata.sources.first.url,
                            );
                            if (imageUrl != null) {
                              FullscreenImageTap.show(
                                context,
                                CachedNetworkImageProvider(imageUrl),
                              );
                            }
                          },
                          onTapUrl: (url) =>
                              const AppLinkHandler().open(context, url),
                          customStylesBuilder: (element) {
                            if (RegExp(r'^h[1-6]$')
                                .hasMatch(element.localName ?? '')) {
                              return {
                                'font-family': 'WixMadeforDisplay',
                                'font-size': '18px',
                                'font-weight': '700',
                                'margin': '12px 0 8px',
                              };
                            }
                            if (element.localName == 'p') {
                              return {'margin': '0 0 12px'};
                            }
                            return null;
                          },
                        ),
                      ],
                    ],
                  ),
                ),
                if (articleBlocks.isNotEmpty)
                  ConstructorBlocksView(blocks: articleBlocks),
                if (rubricBlocks.isNotEmpty)
                  ConstructorBlocksView(blocks: rubricBlocks),
              ],
            ),
              );
            },
          );
        },
      ),
    ),
  );

  String? _imageUrl(String? path) {
    if (path == null || path.isEmpty) return null;
    final uri = Uri.tryParse(path);
    if (uri == null || uri.hasScheme) return path;
    // Относительные пути медиа (uploads/...) живут от корня сайта,
    // а не от /api/ — резолв от baseApiUrl давал /api/uploads/... (404).
    return Uri.parse(ApiUrlsConstant.baseApiUrl)
        .replace(path: '/', query: null, fragment: null)
        .resolveUri(uri)
        .toString();
  }

  String _formatDate(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}.'
      '${date.month.toString().padLeft(2, '0')}.${date.year}';

  String _normalizeHtml(String value) => value.replaceAllMapped(
    RegExp(r'&lt;/?[a-zA-Z][^&]*?&gt;'),
    (match) => match.group(0)!.replaceAll('&lt;', '<').replaceAll('&gt;', '>'),
  );
}
