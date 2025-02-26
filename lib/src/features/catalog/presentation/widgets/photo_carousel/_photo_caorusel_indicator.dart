part of 'package:grodno_sto/src/features/catalog/presentation/widgets/photo_carousel/photo_carousel.dart';

class _PhotoCarouselIndicator extends StatelessWidget {
  const _PhotoCarouselIndicator({
    required int imagesLength,
    required int currentPage,
  })  : _currentPage = currentPage,
        _imagesLength = imagesLength;

  final int _imagesLength;
  final int _currentPage;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        _imagesLength,
        (index) => Expanded(
          child: Container(
            height: 4,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(2), // Закругление углов
              color: _currentPage == index
                  ? const Color(0xFF1E1E1E)
                  : const Color(0xFFD9D9D9),
            ),
          ),
        ),
      ),
    );
  }
}
