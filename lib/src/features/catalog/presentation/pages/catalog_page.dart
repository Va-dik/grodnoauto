import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/features/catalog/data/datasources/remote/catalog_remote_datasource.dart';
import 'package:grodno_sto/src/features/catalog/data/repositories/catalog_repository_impl.dart';
import 'package:grodno_sto/src/features/catalog/domain/entities/catalog_product.dart';
import 'package:grodno_sto/src/features/catalog/presentation/bloc/catalog_bloc.dart';
import 'package:grodno_sto/src/features/catalog/presentation/widgets/catalog_app_bar.dart';
import 'package:grodno_sto/src/features/catalog/presentation/widgets/catalog_car_card/catalog_car_card.dart';
import 'package:grodno_sto/src/features/site_pages/presentation/widgets/constructor_blocks_section.dart';

final class CatalogPage extends StatelessWidget {
  const CatalogPage({
    super.key,
    this.brandId,
    this.brandName,
    this.categorySlug,
    this.categoryName,
  });

  final int? brandId;
  final String? brandName;
  final String? categorySlug;
  final String? categoryName;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CatalogBloc(
        catalogRepository: CatalogRepositoryImpl(
          remoteDataSource: CatalogRemoteDataSourceImpl(apiClient: ApiClient()),
        ),
        brandId: brandId,
        categorySlug: categorySlug,
      )..add(const CatalogEvent.loadCatalog()),
      child: _StandaloneCatalogPage(
        title: categoryName ?? brandName ?? 'Каталог',
        categorySlug: categorySlug,
      ),
    );
  }
}

class CatalogTab extends StatelessWidget {
  const CatalogTab({super.key});

  @override
  Widget build(BuildContext context) => const _CatalogView();
}

class _StandaloneCatalogPage extends StatelessWidget {
  const _StandaloneCatalogPage({required this.title, this.categorySlug});

  final String title;
  final String? categorySlug;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CatalogAppBar(title: title),
      body: _CatalogView(categorySlug: categorySlug),
    );
  }
}

class _CatalogView extends StatelessWidget {
  const _CatalogView({this.categorySlug});

  final String? categorySlug;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CatalogBloc, CatalogState>(
      builder: (context, state) => state.when(
        initial: () => const Center(child: CircularProgressIndicator()),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (message) => _CatalogError(
          message: message,
          onRetry: () =>
              context.read<CatalogBloc>().add(const CatalogEvent.loadCatalog()),
        ),
        ready: (page, isLoadingMore, errorMessage) {
          if (page.products.isEmpty) {
            return RefreshIndicator(
              onRefresh: () => _refresh(context),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  const SizedBox(height: 180),
                  Center(
                    child: Text(
                      context.read<CatalogBloc>().searchQuery.isEmpty
                          ? 'В каталоге пока нет товаров.'
                          : 'По запросу ничего не найдено.',
                    ),
                  ),
                ],
              ),
            );
          }

          return NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              if (notification.metrics.pixels >=
                  notification.metrics.maxScrollExtent - 300) {
                context.read<CatalogBloc>().add(const CatalogEvent.loadMore());
              }
              return false;
            },
            child: RefreshIndicator(
              onRefresh: () => _refresh(context),
              child: AdaptiveLayout.usesCatalogGrid(context)
                  ? _TabletCatalogGrid(
                      products: page.products,
                      categorySlug: categorySlug,
                      isLoadingMore: isLoadingMore,
                      errorMessage: errorMessage,
                    )
                  : _CatalogList(
                      products: page.products,
                      categorySlug: categorySlug,
                      isLoadingMore: isLoadingMore,
                      errorMessage: errorMessage,
                    ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _refresh(BuildContext context) async {
    final bloc = context.read<CatalogBloc>();
    bool isLoading(CatalogState state) =>
        state.maybeWhen(loading: () => true, orElse: () => false);
    final stateBefore = bloc.state;
    var sawLoading = false;
    final done = Completer<void>();

    void finish() {
      if (!done.isCompleted) done.complete();
    }

    final subscription = bloc.stream.listen((state) {
      if (isLoading(state)) {
        sawLoading = true;
      } else if (sawLoading || state != stateBefore) {
        finish();
      }
    });

    final timer = Timer(const Duration(seconds: 15), finish);
    bloc.add(const CatalogEvent.refresh());
    await done.future;
    timer.cancel();
    await subscription.cancel();
  }
}

class _CatalogList extends StatelessWidget {
  const _CatalogList({
    required this.products,
    required this.categorySlug,
    required this.isLoadingMore,
    required this.errorMessage,
  });

  final List<CatalogProduct> products;
  final String? categorySlug;
  final bool isLoadingMore;
  final String? errorMessage;

  @override
  Widget build(BuildContext context) => ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: products.length + 2,
        itemBuilder: (context, index) {
          if (index < products.length) {
            return CatalogCarCard(product: products[index]);
          }

          if (index == products.length) {
            final slug = categorySlug;
            return slug == null
                ? const SizedBox.shrink()
                : CategoryConstructorBlocksSection(slug: slug);
          }

          if (isLoadingMore) {
            return const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            );
          }

          if (errorMessage != null) {
            return _CatalogError(
              message: errorMessage!,
              onRetry: () =>
                  context.read<CatalogBloc>().add(const CatalogEvent.loadMore()),
            );
          }

          return const SizedBox(height: 12);
        },
      );
}

/// На широких окнах число колонок определяется фактической шириной ячейки,
/// а не фиксированным значением для любого планшета.
class _TabletCatalogGrid extends StatelessWidget {
  const _TabletCatalogGrid({
    required this.products,
    required this.categorySlug,
    required this.isLoadingMore,
    required this.errorMessage,
  });

  final List<CatalogProduct> products;
  final String? categorySlug;
  final bool isLoadingMore;
  final String? errorMessage;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, constraints) {
          final columns = AdaptiveLayout.gridColumnCount(
            constraints.maxWidth,
            minItemWidth: 300,
            spacing: 12,
            horizontalPadding: 12,
            maxColumns: 4,
          );

          return CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                sliver: SliverGrid(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 4,
                    mainAxisSpacing: 4,
                    mainAxisExtent: 364,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) =>
                        CatalogCarCard(product: products[index]),
                    childCount: products.length,
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: categorySlug == null
                    ? const SizedBox.shrink()
                    : CategoryConstructorBlocksSection(slug: categorySlug!),
              ),
              SliverToBoxAdapter(
                child: isLoadingMore
                    ? const Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(child: CircularProgressIndicator()),
                      )
                    : errorMessage != null
                        ? _CatalogError(
                            message: errorMessage!,
                            onRetry: () => context
                                .read<CatalogBloc>()
                                .add(const CatalogEvent.loadMore()),
                          )
                        : const SizedBox(height: 12),
              ),
            ],
          );
        },
      );
}

class _CatalogError extends StatelessWidget {
  const _CatalogError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Повторить'),
            ),
          ],
        ),
      ),
    );
  }
}
