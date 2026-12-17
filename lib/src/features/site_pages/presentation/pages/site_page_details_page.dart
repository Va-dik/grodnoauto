import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/presentation/utils/app_link_handler.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:grodno_sto/src/features/site_pages/data/datasources/remote/site_pages_remote_data_source.dart';
import 'package:grodno_sto/src/features/site_pages/data/repositories/site_pages_repository_impl.dart';
import 'package:grodno_sto/src/features/site_pages/domain/entities/site_page.dart';
import 'package:grodno_sto/src/features/site_pages/presentation/bloc/site_pages_bloc.dart';
import 'package:grodno_sto/src/features/site_pages/presentation/widgets/site_page_block_renderer.dart';
import 'package:grodno_sto/src/features/site_pages/presentation/widgets/site_page_html.dart';
import 'package:grodno_sto/src/features/site_pages/presentation/widgets/site_page_utils.dart';

class SitePageDetailsPage extends StatelessWidget {
  const SitePageDetailsPage({super.key, required this.slug});

  final String slug;

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => SitePagesBloc(
      repository: SitePagesRepositoryImpl(
        remoteDataSource: SitePagesRemoteDataSourceImpl(apiClient: ApiClient()),
      ),
    )..add(SitePagesEvent.loadPage(slug)),
    child: _SitePageDetailsView(slug: slug),
  );
}

class _SitePageDetailsView extends StatelessWidget {
  const _SitePageDetailsView({required this.slug});

  final String slug;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: const CustomAppBar(title: null),
    body: BlocBuilder<SitePagesBloc, SitePagesState>(
      builder: (context, state) => state.when(
        initial: () => const Center(child: CircularProgressIndicator()),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (message) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(message, textAlign: TextAlign.center),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () => context.read<SitePagesBloc>().add(
                    SitePagesEvent.loadPage(slug),
                  ),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Повторить'),
                ),
              ],
            ),
          ),
        ),
        listLoaded: (_) => const Center(child: CircularProgressIndicator()),
        pageLoaded: (page) => _SitePageContent(page: page),
      ),
    ),
  );
}

class _SitePageContent extends StatelessWidget {
  const _SitePageContent({required this.page});

  final SitePage page;

  @override
  Widget build(BuildContext context) {
    final imageUrl = const SitePageUrlResolver().resolveImage(page.image);
    final blocks = [...page.blocks]
      ..sort((first, second) {
        final byOrder = first.order.compareTo(second.order);
        return byOrder != 0 ? byOrder : first.id.compareTo(second.id);
      });

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (imageUrl != null)
            CachedNetworkImage(
              imageUrl: imageUrl,
              height: 240,
              fit: BoxFit.cover,
              placeholder: (_, _) => const SizedBox(
                height: 240,
                child: Center(child: CircularProgressIndicator()),
              ),
              errorWidget: (_, _, _) => const SizedBox.shrink(),
            ),
          if (page.title.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
              child: Text(
                page.title,
                style: Theme.of(context).textTheme.headlineLarge,
              ),
            ),
          if (page.description?.isNotEmpty == true)
            SitePageHtml(
              html: page.description!,
              onTapUrl: (url) => const AppLinkHandler().open(context, url),
            ),
          for (final block in blocks) SitePageBlockRenderer(block: block),
        ],
      ),
    );
  }
}
