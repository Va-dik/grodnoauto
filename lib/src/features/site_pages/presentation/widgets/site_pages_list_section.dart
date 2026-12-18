import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/features/site_pages/data/datasources/remote/site_pages_remote_data_source.dart';
import 'package:grodno_sto/src/features/site_pages/data/repositories/site_pages_repository_impl.dart';
import 'package:grodno_sto/src/features/site_pages/domain/entities/site_page.dart';
import 'package:grodno_sto/src/features/site_pages/presentation/bloc/site_pages_bloc.dart';
import 'package:grodno_sto/src/features/site_pages/presentation/pages/site_page_details_page.dart';
import 'package:grodno_sto/src/features/site_pages/presentation/widgets/site_page_utils.dart';

class SitePagesListSection extends StatelessWidget {
  const SitePagesListSection({
    super.key,
    required this.showInServicesOnly,
    this.excludeShowInServices = false,
  });

  final bool showInServicesOnly;

  /// Не показывать страницы сервисных центров (они уже карточками
  /// выше) в общем списке страниц конструктора.
  final bool excludeShowInServices;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => SitePagesBloc(
      repository: SitePagesRepositoryImpl(
        remoteDataSource: SitePagesRemoteDataSourceImpl(apiClient: ApiClient()),
      ),
    )..add(SitePagesEvent.loadPages(showInServicesOnly: showInServicesOnly)),
    child: _SitePagesListView(
      showInServicesOnly: showInServicesOnly,
      excludeShowInServices: excludeShowInServices,
    ),
  );
}

class _SitePagesListView extends StatelessWidget {
  const _SitePagesListView({
    required this.showInServicesOnly,
    required this.excludeShowInServices,
  });

  final bool showInServicesOnly;
  final bool excludeShowInServices;

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<SitePagesBloc, SitePagesState>(
        builder: (context, state) => state.when(
          initial: () => const _Loading(),
          loading: () => const _Loading(),
          error: (message) => _Error(
            message: message,
            onRetry: () => context.read<SitePagesBloc>().add(
              SitePagesEvent.loadPages(showInServicesOnly: showInServicesOnly),
            ),
          ),
          pageLoaded: (_) => const SizedBox.shrink(),
          listLoaded: (loadedPages) {
            final pages = excludeShowInServices
                ? loadedPages.where((page) => !page.showInServices).toList()
                : loadedPages;
            if (pages.isEmpty) return const SizedBox.shrink();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final page in pages) _SitePageListTile(page: page),
              ],
            );
          },
        ),
      );
}

class _SitePageListTile extends StatelessWidget {
  const _SitePageListTile({required this.page});

  final SitePageSummary page;

  @override
  Widget build(BuildContext context) {
    final imageUrl = const SitePageUrlResolver().resolveImage(page.image);
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: imageUrl == null
          ? const CircleAvatar(child: Icon(Icons.article_outlined))
          : ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: imageUrl,
                width: 56,
                height: 56,
                fit: BoxFit.cover,
                errorWidget: (_, _, _) =>
                    const SizedBox(width: 56, child: Icon(Icons.article)),
              ),
            ),
      title: Text(
        page.title,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.titleMedium,
      ),
      subtitle: page.description == null
          ? null
          : Text(
              page.description!,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
      trailing: const Icon(Icons.chevron_right),
      onTap: page.slug.isEmpty
          ? null
          : () => Navigator.of(context).push<void>(
              MaterialPageRoute<void>(
                builder: (_) => SitePageDetailsPage(slug: page.slug),
              ),
            ),
    );
  }
}

class _Loading extends StatelessWidget {
  const _Loading();

  @override
  Widget build(BuildContext context) => const SizedBox(
    height: 96,
    child: Center(child: CircularProgressIndicator()),
  );
}

class _Error extends StatelessWidget {
  const _Error({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(16),
    child: Row(
      children: [
        Expanded(child: Text(message)),
        IconButton(
          onPressed: onRetry,
          icon: const Icon(Icons.refresh),
          tooltip: 'Повторить',
        ),
      ],
    ),
  );
}
