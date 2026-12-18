import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expansion_tile_list/expansion_tile_list.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/form_placements/form_placement_service.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:grodno_sto/src/core/presentation/utils/app_link_handler.dart';
import 'package:grodno_sto/src/features/catalog/presentation/widgets/photo_carousel/photo_carousel.dart';
import 'package:grodno_sto/src/features/product/data/datasources/remote/product_remote_data_source.dart';
import 'package:grodno_sto/src/features/product/data/datasources/remote/usd_exchange_rate_remote_data_source.dart';
import 'package:grodno_sto/src/features/product/data/repositories/product_repository_impl.dart';
import 'package:grodno_sto/src/features/product/domain/entities/product_details.dart';
import 'package:grodno_sto/src/features/product/presentation/bloc/product_bloc.dart';
import 'package:grodno_sto/src/features/product/presentation/pages/product_action_page.dart';
import 'package:grodno_sto/src/features/product/presentation/widgets/product_details_badges.dart';
import 'package:grodno_sto/src/features/product/presentation/widgets/product_details_html.dart';

class ProductDetailsPage extends StatelessWidget {
  const ProductDetailsPage({required this.slug, super.key});

  final String slug;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProductBloc(
        productRepository: ProductRepositoryImpl(
          remoteDataSource: ProductRemoteDataSourceImpl(apiClient: ApiClient()),
          usdExchangeRateDataSource: UsdExchangeRateRemoteDataSourceImpl(),
        ),
      )..add(ProductEvent.load(slug)),
      child: const _ProductDetailsView(),
    );
  }
}

class _ProductDetailsView extends StatelessWidget {
  const _ProductDetailsView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductBloc, ProductState>(
      builder: (context, state) => state.when(
        initial: () => const _ProductLoadingView(),
        loading: () => const _ProductLoadingView(),
        failure: (message, slug) => Scaffold(
          appBar: const CustomAppBar(title: null),
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(message, textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () => context.read<ProductBloc>().add(
                      ProductEvent.retry(slug),
                    ),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Повторить'),
                  ),
                ],
              ),
            ),
          ),
        ),
        loaded: (product, usdExchangeRate) =>
            _ProductContent(product: product, usdExchangeRate: usdExchangeRate),
      ),
    );
  }
}

class _ProductLoadingView extends StatelessWidget {
  const _ProductLoadingView();

  @override
  Widget build(BuildContext context) => const Scaffold(
    appBar: CustomAppBar(title: null),
    body: Center(child: CircularProgressIndicator()),
  );
}

class _ProductContent extends StatelessWidget {
  const _ProductContent({required this.product, required this.usdExchangeRate});

  final ProductDetails product;
  final double? usdExchangeRate;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: null),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            _ProductGallery(product: product),
            const SizedBox(height: 24),
            _ProductHeading(product: product),
            const SizedBox(height: 16),
            _AvailabilityPriceBanner(
              product: product,
              usdExchangeRate: usdExchangeRate,
            ),
            // promo_url: как в каталоге, открывается во встроенном
            // WebView; в карточке раньше ссылка вообще не показывалась.
            if (product.promoUrl?.trim().isNotEmpty == true) ...[
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => const AppLinkHandler().open(
                    context,
                    product.promoUrl!.trim(),
                  ),
                  icon: const Icon(Icons.local_offer_outlined),
                  label: const Text('Специальное предложение'),
                ),
              ),
            ],
            if (product.specifications.isNotEmpty) ...[
              const SizedBox(height: 24),
              _ProductSpecsGrid(specifications: product.specifications),
              const SizedBox(height: 24),
              _SpecificationsTile(specifications: product.specifications),
            ],
            // Как на сайте: тест-драйв отключён у автомобиля —
            // баннера записи в приложении нет.
            if (product.testDriveAvailable) ...[
              const SizedBox(height: 16),
              FormPlacementVisibility(
                placementKey: 'test_drive',
                child: _TestDriveBanner(product: product),
              ),
            ],
            if (product.description?.trim().isNotEmpty == true) ...[
              const SizedBox(height: 24),
              ProductDetailsHtml(
                html: product.description!,
                onTapUrl: (url) => const AppLinkHandler().open(context, url),
              ),
            ],
            if (product.sostav?.trim().isNotEmpty == true) ...[
              const SizedBox(height: 24),
              Text('Состав', style: Theme.of(context).textTheme.titleLarge),
              ProductDetailsHtml(
                html: product.sostav!,
                onTapUrl: (url) => const AppLinkHandler().open(context, url),
              ),
            ],
            if (product.additionalInfo?.trim().isNotEmpty == true) ...[
              const SizedBox(height: 24),
              Text(
                'Дополнительная информация',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              ProductDetailsHtml(
                html: product.additionalInfo!,
                onTapUrl: (url) => const AppLinkHandler().open(context, url),
              ),
            ],
          ],
        ),
      ),
      bottomNavigationBar: _ProductActions(product: product),
    );
  }
}

class _ProductGallery extends StatelessWidget {
  const _ProductGallery({required this.product});

  final ProductDetails product;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 260,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          children: [
            if (product.images.isEmpty)
              Image.asset(
                'assets/images/car_direction_left_4x.png',
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.contain,
              )
            else
              PhotoCarouselWidget(
                images: product.images,
                enableFullscreen: true,
              ),
            Positioned(
              top: 12,
              left: 12,
              child: ProductDetailsBadges(product: product),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductHeading extends StatelessWidget {
  const _ProductHeading({required this.product});

  final ProductDetails product;

  @override
  Widget build(BuildContext context) {
    final priceStyle = Theme.of(context).textTheme.headlineMedium;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                product.name,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              if (product.categoryName != null)
                Text(
                  product.categoryName!,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                product.price == null
                    ? 'Цена по запросу'
                    : '${product.price!.toStringAsFixed(0)} руб.',
                style: priceStyle?.copyWith(
                  // Цена чуть крупнее названия.
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                  color: product.isPriceReduced
                      ? const Color(0xFFFF493F)
                      : null,
                ),
                textAlign: TextAlign.end,
                maxLines: 2,
              ),
              if (product.originalPrice != null)
                Text(
                  '${product.originalPrice!.toStringAsFixed(0)} руб.',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SpecificationsTile extends StatelessWidget {
  const _SpecificationsTile({required this.specifications});

  final List<ProductSpecification> specifications;

  @override
  Widget build(BuildContext context) {
    final technical = specifications
        .where(
          (specification) =>
              specification.group == ProductSpecificationGroup.technical,
        )
        .toList();
    final modification = specifications
        .where(
          (specification) =>
              specification.group == ProductSpecificationGroup.modification,
        )
        .toList();
    final engine = specifications
        .where(
          (specification) =>
              specification.group == ProductSpecificationGroup.engine,
        )
        .toList();

    final sections = <({String title, List<ProductSpecification> specs})>[
      if (technical.isNotEmpty)
        (title: 'Технические характеристики', specs: technical),
      if (modification.isNotEmpty) (title: 'Модификация', specs: modification),
      if (engine.isNotEmpty) (title: 'Двигатель', specs: engine),
    ];

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: ExpansionTileList(
        key: const PageStorageKey<String>('product-specifications-list'),
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        initialExpandedIndexes: const [0],
        children: [
          ExpansionTile(
            backgroundColor: Colors.black,
            collapsedBackgroundColor: Colors.black,
            textColor: Colors.white,
            collapsedTextColor: Colors.white,
            trailing: const Icon(Icons.expand_more, color: Colors.white),
            iconColor: Colors.white,
            collapsedIconColor: Colors.white,
            tilePadding: const EdgeInsets.symmetric(horizontal: 16),
            childrenPadding: EdgeInsets.zero,
            shape: const RoundedRectangleBorder(),
            collapsedShape: const RoundedRectangleBorder(),
            title: const Text(
              'Характеристики',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            children: [
              Container(
                width: double.infinity,
                color: Colors.white,
                padding: const EdgeInsets.all(8),
                child: _SpecificationSection(sections: sections),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SpecificationSection extends StatelessWidget {
  const _SpecificationSection({required this.sections});

  final List<({String title, List<ProductSpecification> specs})> sections;

  @override
  Widget build(BuildContext context) {
    return ExpansionTileList(
      key: const PageStorageKey<String>('product-specification-sections'),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      expansionMode: ExpansionMode.any,
      initialExpandedIndexes: sections.isEmpty ? const [] : const [0],
      itemGapSize: 16,
      itemBuilder: (context, index, child) =>
          ClipRRect(borderRadius: BorderRadius.circular(8), child: child),
      children: [
        for (final section in sections)
          ExpansionTile(
            backgroundColor: const Color(0xFFF4F4F4),
            collapsedBackgroundColor: const Color(0xFFF4F4F4),
            tilePadding: const EdgeInsets.symmetric(horizontal: 16),
            childrenPadding: EdgeInsets.zero,
            shape: const RoundedRectangleBorder(),
            trailing: const Icon(Icons.expand_more),
            collapsedShape: const RoundedRectangleBorder(),
            leading: const Icon(Icons.sell_outlined, color: Colors.black),
            title: Text(
              section.title,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            children: [
              for (var index = 0; index < section.specs.length; index++)
                _SpecificationRow(
                  specification: section.specs[index],
                  background: index.isEven
                      ? Colors.white
                      : const Color(0xFFF4F4F4),
                ),
            ],
          ),
      ],
    );
  }
}

class _SpecificationRow extends StatelessWidget {
  const _SpecificationRow({
    required this.specification,
    required this.background,
  });

  final ProductSpecification specification;
  final Color background;

  @override
  Widget build(BuildContext context) => Container(
    color: background,
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: Text(specification.name)),
        const SizedBox(width: 16),
        Expanded(child: Text(specification.value, textAlign: TextAlign.end)),
      ],
    ),
  );
}

class _ProductSpecsGrid extends StatelessWidget {
  const _ProductSpecsGrid({required this.specifications});

  final List<ProductSpecification> specifications;

  /// Краткий блок характеристик — тот же набор и порядок, что на сайте
  /// в карточке товара (product-quick-chars): объём/мощность одной
  /// строкой, тип двигателя, коробка передач, привод. Значения без
  /// подписей, первое значение характеристики, как на сайте.
  /// Характеристики нет — ячейка пустая, место сохраняется.
  List<String> get _values {
    String? byName(String name) {
      for (final specification in specifications) {
        if (_normalize(specification.name) == _normalize(name)) {
          final value = specification.value.split(', ').first.trim();
          return value.isEmpty ? null : value;
        }
      }
      return null;
    }

    final volume = byName('Объем двигателя');
    final power = byName('Мощность двигателя');
    final engineLine = switch ((volume, power)) {
      (final v?, final p?) => '$v л. / $p',
      (final v?, null) => '$v л. / —',
      // На сайте без объёма строка скрывается вместе с мощностью;
      // здесь мощность показываем, место ячейки сохраняется всегда.
      (null, final p?) => p,
      (null, null) => '',
    };
    return [
      engineLine,
      byName('Тип двигателя') ?? '',
      byName('Коробка передач') ?? '',
      byName('Привод') ?? '',
    ];
  }

  static String _normalize(String value) =>
      value.trim().toLowerCase().replaceAll('ё', 'е');

  @override
  Widget build(BuildContext context) {
    const itemStyle = TextStyle(fontSize: 16, fontWeight: FontWeight.w500);
    return LayoutBuilder(
      builder: (context, constraints) => Wrap(
        spacing: 16,
        runSpacing: 16,
        children: _values.map((value) {
          return SizedBox(
            width: (constraints.maxWidth - 16) / 2,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.star_rate_rounded, size: 20),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    // Пустая ячейка сохраняет высоту строки.
                    value.isEmpty ? ' ' : value,
                    style: itemStyle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _TestDriveBanner extends StatelessWidget {
  const _TestDriveBanner({required this.product});

  final ProductDetails product;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 120,
    child: CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: () => openFormPlacement(
        context,
        key: 'test_drive',
        nativeBuilder: (_) => ProductActionPage(
          product: product,
          actionType: ProductActionType.testDrive,
        ),
      ),
      child: Image.asset('assets/images/test_drive_banner.png'),
    ),
  );
}

class _AvailabilityPriceBanner extends StatefulWidget {
  const _AvailabilityPriceBanner({
    required this.product,
    required this.usdExchangeRate,
  });

  final ProductDetails product;
  final double? usdExchangeRate;

  @override
  State<_AvailabilityPriceBanner> createState() =>
      _AvailabilityPriceBannerState();
}

class _AvailabilityPriceBannerState extends State<_AvailabilityPriceBanner> {
  double? _eurExchangeRate;

  @override
  void initState() {
    super.initState();
    _loadEurExchangeRate();
  }

  Future<void> _loadEurExchangeRate() async {
    try {
      final rate = await UsdExchangeRateRemoteDataSourceImpl()
          .getEurExchangeRate();
      if (mounted) setState(() => _eurExchangeRate = rate);
    } catch (_) {
      // Курс евро необязателен: без него плашка просто не показывается,
      // как и плашка доллара при недоступном курсе USD.
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final statusColor = product.isAvailable
        ? const Color(0xFF25C65A)
        : const Color(0xFF989AAB);
    final chips = <Widget>[
      if (widget.usdExchangeRate != null && product.price != null)
        _CurrencyPriceChip(
          symbol: '\$',
          price: product.price! / widget.usdExchangeRate!,
        ),
      if (_eurExchangeRate != null && product.price != null)
        _CurrencyPriceChip(
          symbol: '€',
          price: product.price! / _eurExchangeRate!,
        ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(width: 3, height: 44, color: statusColor),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              product.isAvailable ? 'В наличии' : 'Нет в наличии',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
          if (chips.isNotEmpty)
            Flexible(
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.end,
                children: chips,
              ),
            ),
        ],
      ),
    );
  }
}

class _CurrencyPriceChip extends StatelessWidget {
  const _CurrencyPriceChip({required this.symbol, required this.price});

  final String symbol;
  final double price;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
    decoration: BoxDecoration(
      color: const Color(0xFFE5E9FF),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Text(
      '$symbol${_formatCurrencyPrice(price)}',
      style: const TextStyle(fontWeight: FontWeight.w600),
    ),
  );
}

String _formatCurrencyPrice(double price) {
  final wholeDollars = price.round().toString();
  final groupedDigits = StringBuffer();
  for (var index = 0; index < wholeDollars.length; index++) {
    if (index > 0 && (wholeDollars.length - index) % 3 == 0) {
      groupedDigits.write(',');
    }
    groupedDigits.write(wholeDollars[index]);
  }
  return groupedDigits.toString();
}

class _ProductActions extends StatelessWidget {
  const _ProductActions({required this.product});

  final ProductDetails product;

  @override
  Widget build(BuildContext context) => SafeArea(
    minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
    child: Row(
      children: [
        Expanded(
          child: FormPlacementVisibility(
            placementKey: 'reserve',
            child: ElevatedButton(
              onPressed: () => openFormPlacement(
                context,
                key: 'reserve',
                nativeBuilder: (_) => ProductActionPage(
                  product: product,
                  actionType: ProductActionType.reservation,
                ),
              ),
              child: const Text('Зарезервировать'),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: FormPlacementVisibility(
            placementKey: 'consultation',
            child: OutlinedButton(
              onPressed: () => openFormPlacement(
                context,
                key: 'consultation',
                nativeBuilder: (_) => ProductActionPage(
                  product: product,
                  actionType: ProductActionType.consultation,
                ),
              ),
              child: const Text('Консультация'),
            ),
          ),
        ),
      ],
    ),
  );
}
