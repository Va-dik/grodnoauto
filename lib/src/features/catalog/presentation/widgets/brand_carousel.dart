import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/features/catalog/data/datasources/remote/catalog_remote_datasource.dart';
import 'package:grodno_sto/src/features/catalog/data/repositories/catalog_repository_impl.dart';
import 'package:grodno_sto/src/features/catalog/domain/entities/catalog_brand.dart';
import 'package:grodno_sto/src/features/catalog/presentation/bloc/catalog_brands_bloc.dart';
import 'package:grodno_sto/src/features/catalog/presentation/pages/catalog_page.dart';

class BrandCarousel extends StatelessWidget {
  const BrandCarousel({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CatalogBrandsBloc(
        repository: CatalogRepositoryImpl(
          remoteDataSource: CatalogRemoteDataSourceImpl(apiClient: ApiClient()),
        ),
      )..add(const CatalogBrandsEvent.load()),
      child: const _BrandCarouselContent(),
    );
  }
}

class _BrandCarouselContent extends StatelessWidget {
  const _BrandCarouselContent();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CatalogBrandsBloc, CatalogBrandsState>(
      builder: (context, state) => state.when(
        initial: () => const SizedBox.shrink(),
        loading: () => const SizedBox(
          height: 172,
          child: Center(child: CircularProgressIndicator()),
        ),
        ready: (brands) {
          if (brands.isEmpty) return const SizedBox();
          final screenWidth = MediaQuery.sizeOf(context).width;
          final isTablet = AdaptiveLayout.isTablet(context);
          // Ширина карточки фиксирована по классу экрана: делить
          // экран на число марок нельзя — при десяти марках карточки
          // схлопывались в щели. Лишние марки уходят в скролл, а
          // minWidth центрирует ряд, когда марок мало.
          final cardWidth = context.adaptive<double>(
            compact: 172,
            medium: 200,
            expanded: 220,
            large: 240,
          );
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: screenWidth - 24),
              child: SizedBox(
                height: isTablet ? 220 : 172,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: brands
                      .map(
                        (brand) => _BrandCard(brand: brand, width: cardWidth),
                      )
                      .toList(),
                ),
              ),
            ),
          );
        },
        error: (message) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SizedBox(
            height: 60,
            child: Row(
              children: [
                Expanded(child: Text(message)),
                IconButton(
                  tooltip: 'Повторить загрузку марок',
                  onPressed: () => context.read<CatalogBrandsBloc>().add(
                    const CatalogBrandsEvent.load(),
                  ),
                  icon: const Icon(Icons.refresh),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BrandCard extends StatelessWidget {
  const _BrandCard({required this.brand, required this.width});

  final CatalogBrand brand;
  final double width;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push<void>(
        context,
        MaterialPageRoute<void>(
          builder: (_) => CatalogPage(brandId: brand.id, brandName: brand.name),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: SizedBox(
            width: width,
            child: Stack(
              fit: StackFit.expand,
              children: [
                ColoredBox(
                  color: const Color(0xFF20252A),
                  child: brand.imageUrl == null || brand.imageUrl!.isEmpty
                      ? const Center(
                          child: Icon(
                            Icons.directions_car_filled,
                            color: Colors.white54,
                            size: 52,
                          ),
                        )
                      : CachedNetworkImage(
                          imageUrl: _imageUrl(brand.imageUrl!),
                          fit: BoxFit.cover,
                          errorWidget: (context, url, error) => const Center(
                            child: Icon(
                              Icons.directions_car_filled,
                              color: Colors.white54,
                            ),
                          ),
                        ),
                ),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Color(0xE6000000)],
                      stops: [0.25, 1],
                    ),
                  ),
                ),
                Positioned(
                  left: 14,
                  right: 8,
                  bottom: 12,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        brand.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        '${brand.modelsAmount} моделей',
                        style: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(color: const Color(0xFFBDBDBF)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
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
