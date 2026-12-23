import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/api_client/enum/http_method_enum.dart';
import 'package:grodno_sto/src/features/site_pages/data/dto/site_page_dto.dart';
import 'package:grodno_sto/src/features/site_pages/domain/entities/site_page.dart';
import 'package:grodno_sto/src/features/site_pages/presentation/widgets/site_page_block_renderer.dart';

/// Блоки конструктора статьи и её рубрики (`GET /api/info/{slug}`:
/// `blocks` + `rubric_blocks`). Ошибка/старый бэк — пустые списки,
/// статья показывается по description, как раньше.
Future<({List<SitePageBlock> blocks, List<SitePageBlock> rubricBlocks})>
loadArticleConstructorBlocks(String slug) async {
  try {
    final response = await ApiClient().request(
      endpoint: '${ApiUrlsConstant.info}/$slug',
      method: HttpMethodsEnum.get,
    );
    final data = response.data;
    final payload = data is Map ? data['data'] : null;
    if (payload is! Map) {
      return (blocks: const <SitePageBlock>[], rubricBlocks: const <SitePageBlock>[]);
    }
    return (
      blocks: parseConstructorBlocks(payload['blocks']),
      rubricBlocks: parseConstructorBlocks(payload['rubric_blocks']),
    );
  } catch (_) {
    return (blocks: const <SitePageBlock>[], rubricBlocks: const <SitePageBlock>[]);
  }
}

List<SitePageBlock> parseConstructorBlocks(Object? raw) {
  if (raw is! List) return const [];
  final blocks = raw
      .whereType<Map<String, dynamic>>()
      .map((item) => SitePageBlockDto.fromJson(item).toEntity())
      .toList()
    ..sort((first, second) {
      final byOrder = first.order.compareTo(second.order);
      return byOrder != 0 ? byOrder : first.id.compareTo(second.id);
    });
  return blocks;
}

/// Рендер готового списка блоков конструктора существующим рендерером.
class ConstructorBlocksView extends StatelessWidget {
  const ConstructorBlocksView({super.key, required this.blocks});

  final List<SitePageBlock> blocks;

  @override
  Widget build(BuildContext context) => AdaptiveContent(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final block in blocks) SitePageBlockRenderer(block: block),
      ],
    ),
  );
}

/// Блоки конструктора категории каталога (`GET /api/catalog/{slug}`:
/// `categories[0].blocks`), как на сайте после основного контента.
/// Ошибка/старый бэк — пустое место, каталог не ломается.
class CategoryConstructorBlocksSection extends StatefulWidget {
  const CategoryConstructorBlocksSection({super.key, required this.slug});

  final String slug;

  @override
  State<CategoryConstructorBlocksSection> createState() =>
      _CategoryConstructorBlocksSectionState();
}

class _CategoryConstructorBlocksSectionState
    extends State<CategoryConstructorBlocksSection> {
  late final Future<List<SitePageBlock>> _blocks = _load();

  Future<List<SitePageBlock>> _load() async {
    try {
      final response = await ApiClient().request(
        endpoint: '${ApiUrlsConstant.catalog}/${widget.slug}',
        method: HttpMethodsEnum.get,
        queryParameters: const {'perPage': 1},
      );
      final data = response.data;
      final payload = data is Map ? data['data'] : null;
      final categories = payload is Map ? payload['categories'] : null;
      if (categories is List && categories.isNotEmpty) {
        final category = categories.first;
        if (category is Map) {
          return parseConstructorBlocks(category['blocks']);
        }
      }
      return const [];
    } catch (_) {
      return const [];
    }
  }

  @override
  Widget build(BuildContext context) =>
      FutureBuilder<List<SitePageBlock>>(
        future: _blocks,
        builder: (context, snapshot) {
          final blocks = snapshot.data ?? const <SitePageBlock>[];
          if (blocks.isEmpty) return const SizedBox.shrink();
          return ConstructorBlocksView(blocks: blocks);
        },
      );
}
