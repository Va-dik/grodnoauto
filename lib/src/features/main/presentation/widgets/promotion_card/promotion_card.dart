import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/presentation/utils/app_link_handler.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/features/info/domain/entities/info_item.dart';
import 'package:grodno_sto/src/features/info/presentation/bloc/info_bloc.dart';
import 'package:grodno_sto/src/features/info/presentation/pages/info_item_details_page.dart';

class PromotionCard extends StatelessWidget {
  final InfoItem promotionModel;

  const PromotionCard({super.key, required this.promotionModel});

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: () {
        final repository = context.read<InfoBloc>().repository;
        Navigator.push<void>(
          context,
          MaterialPageRoute<void>(
            builder: (_) => BlocProvider(
              create: (_) =>
                  InfoBloc(repository: repository)
                    ..add(InfoEvent.loadInfoItem(promotionModel.slug)),
              child: InfoItemDetailsPage(slug: promotionModel.slug),
            ),
          ),
        );
      },
      child: Container(
        width: context.adaptive<double>(
          compact: 280,
          medium: 320,
          expanded: 340,
          large: 360,
        ),
        // 250 не хватало: заголовок в две строки + превью давали
        // overflow 16 px на планшете.
        height: AdaptiveLayout.isTablet(context) ? 320 : 276,
        decoration: const BoxDecoration(
          color: Color(0xFFF4F4F4),
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (promotionModel.image != null)
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(4),
                ),
                child: CachedNetworkImage(
                  imageUrl: _imageUrl(promotionModel.image!),
                  width: double.infinity,
                  height: AdaptiveLayout.isTablet(context) ? 190 : 140,
                  fit: BoxFit.cover,
                  errorWidget: (_, _, _) => const SizedBox(
                    height: 140,
                    child: Center(child: Icon(Icons.image_not_supported)),
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    promotionModel.type == InfoItemType.discount
                        ? 'Акция'
                        : 'Новости',
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    promotionModel.name,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  if (promotionModel.previewDescription.isNotEmpty)
                    SizedBox(
                      height: promotionModel.image == null ? 54 : 20,
                      child: ClipRect(
                        child: HtmlWidget(
                          promotionModel.previewDescription,
                          textStyle: Theme.of(context).textTheme.bodySmall,
                          customStylesBuilder: (element) =>
                              element.localName == 'p' ? {'margin': '0'} : null,
                          onTapUrl: (url) =>
                              const AppLinkHandler().open(context, url),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _imageUrl(String path) {
    final uri = Uri.tryParse(path);
    if (uri == null || uri.hasScheme) return path;
    // Относительные пути медиа (uploads/...) живут от корня сайта,
    // а не от /api/ — резолв от baseApiUrl давал /api/uploads/... (404).
    return Uri.parse(ApiUrlsConstant.baseApiUrl)
        .replace(path: '/', query: null, fragment: null)
        .resolveUri(uri)
        .toString();
  }
}
