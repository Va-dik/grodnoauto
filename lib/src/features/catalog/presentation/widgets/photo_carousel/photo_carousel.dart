import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
part 'package:grodno_sto/src/features/catalog/presentation/widgets/photo_carousel/_photo_caorusel_indicator.dart';

class PhotoCarouselWidget extends StatefulWidget {
  final List<String> images;

  const PhotoCarouselWidget({super.key, required this.images});
  @override
  State<PhotoCarouselWidget> createState() => _PhotoCarouselWidgetState();
}

class _PhotoCarouselWidgetState extends State<PhotoCarouselWidget> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 24,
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
              return CachedNetworkImage(
                imageUrl: widget.images[index],
                filterQuality: FilterQuality.high,
                fit: BoxFit.cover,
              );
            },
          ),
        ),
        _PhotoCarouselIndicator(
          imagesLength: widget.images.length,
          currentPage: _currentPage,
        ),
      ],
    );
  }
}
