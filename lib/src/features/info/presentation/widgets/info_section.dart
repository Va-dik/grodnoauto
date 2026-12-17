import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/presentation/widgets/carousel_widget/carousel_widget.dart';
import 'package:grodno_sto/src/features/info/data/datasources/remote/info_remote_data_source.dart';
import 'package:grodno_sto/src/features/info/data/repositories/info_repository_impl.dart';
import 'package:grodno_sto/src/features/info/domain/entities/info_item.dart';
import 'package:grodno_sto/src/features/info/presentation/bloc/info_bloc.dart';
import 'package:grodno_sto/src/features/main/presentation/widgets/promotion_card/promotion_card.dart';

class InfoSection extends StatelessWidget {
  const InfoSection({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => InfoBloc(
      repository: InfoRepositoryImpl(
        remoteDataSource: InfoRemoteDataSourceImpl(apiClient: ApiClient()),
      ),
    )..add(const InfoEvent.loadInfo()),
    child: const _InfoSectionView(),
  );
}

class _InfoSectionView extends StatelessWidget {
  const _InfoSectionView();

  @override
  Widget build(BuildContext context) => BlocBuilder<InfoBloc, InfoState>(
    builder: (context, state) => state.when(
      initial: () => const _InfoLoading(),
      loading: () => const _InfoLoading(),
      error: (message) => _InfoError(message: message),
      itemLoaded: (_) => const SizedBox.shrink(),
      listLoaded: (items) {
        final discounts = items
            .where((item) => item.type == InfoItemType.discount)
            .toList();
        final news = items
            .where((item) => item.type == InfoItemType.blog)
            .toList();

        if (discounts.isEmpty && news.isEmpty) {
          return const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Text('Новостей и акций пока нет.'),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (discounts.isNotEmpty)
              _InfoCarousel(title: 'Акции', items: discounts),
            if (news.isNotEmpty) _InfoCarousel(title: 'Новости', items: news),
          ],
        );
      },
    ),
  );
}

class _InfoCarousel extends StatelessWidget {
  const _InfoCarousel({required this.title, required this.items});

  final String title;
  final List<InfoItem> items;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(left: 16),
        child: Text(
          title,
          style: Theme.of(context).textTheme.headlineLarge
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
      ),
      const SizedBox(height: 8),
      CarouselWidget(
        items: items
            .map((item) => PromotionCard(promotionModel: item))
            .toList(),
      ),
      const SizedBox(height: 12),
    ],
  );
}

class _InfoLoading extends StatelessWidget {
  const _InfoLoading();

  @override
  Widget build(BuildContext context) => const SizedBox(
    height: 180,
    child: Center(child: CircularProgressIndicator()),
  );
}

class _InfoError extends StatelessWidget {
  const _InfoError({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(16),
    child: Row(
      children: [
        Expanded(child: Text(message)),
        IconButton(
          onPressed: () =>
              context.read<InfoBloc>().add(const InfoEvent.loadInfo()),
          icon: const Icon(Icons.refresh),
          tooltip: 'Повторить',
        ),
      ],
    ),
  );
}
