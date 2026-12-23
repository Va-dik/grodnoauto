import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/presentation/widgets/fullscreen_image_viewer/fullscreen_image_viewer.dart';
part 'package:grodno_sto/src/features/catalog/presentation/widgets/photo_carousel/_photo_caorusel_indicator.dart';

class PhotoCarouselWidget extends StatefulWidget {
  final List<String> images;
  final bool enableFullscreen;

  /// Как вписывать фото: cover обрезает края, contain показывает
  /// целиком (авто на белом фоне в карточке товара).
  final BoxFit fit;

  const PhotoCarouselWidget({
    super.key,
    required this.images,
    this.enableFullscreen = false,
    this.fit = BoxFit.cover,
  });
  @override
  State<PhotoCarouselWidget> createState() => _PhotoCarouselWidgetState();
}

class _PhotoCarouselWidgetState extends State<PhotoCarouselWidget> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (int page) {
              setState(() {
                _currentPage = page;
              });
            },
            itemCount: widget.images.length,
            itemBuilder: (context, index) {
              final image = CachedNetworkImage(
                imageUrl: widget.images[index],
                filterQuality: FilterQuality.high,
                fit: widget.fit,
              );
              return ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(8)),
                child: widget.enableFullscreen
                    ? FullscreenImageTap(
                        imageProvider: CachedNetworkImageProvider(
                          widget.images[index],
                        ),
                        child: image,
                      )
                    : image,
              );
            },
          ),
        ),
        if (widget.images.length > 1)
          _PhotoCarouselIndicator(
            imagesLength: widget.images.length,
            currentPage: _currentPage,
          ),
      ],
    );
  }
}
