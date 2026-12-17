import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/features/catalog/data/datasources/remote/catalog_remote_datasource.dart';
import 'package:grodno_sto/src/features/catalog/data/repositories/catalog_repository_impl.dart';
import 'package:grodno_sto/src/features/catalog/presentation/bloc/catalog_bloc.dart';
import 'package:grodno_sto/src/features/catalog/presentation/widgets/catalog_car_card/catalog_car_card.dart';
import 'package:grodno_sto/src/features/catalog/presentation/widgets/catalog_app_bar.dart';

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
  const _StandaloneCatalogPage({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CatalogAppBar(title: title),
      body: const _CatalogView(),
    );
  }
}

class _CatalogView extends StatelessWidget {
  const _CatalogView();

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
                  SizedBox(height: 180),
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
              child: ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: page.products.length + 1,
                itemBuilder: (context, index) {
                  if (index < page.products.length) {
                    return CatalogCarCard(product: page.products[index]);
                  }
                  if (isLoadingMore) {
                    return const Padding(
                      padding: EdgeInsets.all(16),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                  if (errorMessage != null) {
                    return _CatalogError(
                      message: errorMessage,
                      onRetry: () => context.read<CatalogBloc>().add(
                        const CatalogEvent.loadMore(),
                      ),
                    );
                  }
                  return const SizedBox(height: 12);
                },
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
    final loading = bloc.stream.firstWhere(isLoading);
    final loaded = bloc.stream.firstWhere((state) => !isLoading(state));
    bloc.add(const CatalogEvent.refresh());
    await loading;
    await loaded;
  }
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
