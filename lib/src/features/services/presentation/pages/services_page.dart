import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/data/models/service_center/service_center_model.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:grodno_sto/src/features/services/data/datasources/remote/services_remote_data_source.dart';
import 'package:grodno_sto/src/features/services/data/repositories/services_repository_impl.dart';
import 'package:grodno_sto/src/features/services/presentation/bloc/services_bloc.dart';
import 'package:grodno_sto/src/features/services/presentation/widgets/service_center_card.dart';
import 'package:grodno_sto/src/features/site_pages/data/datasources/remote/site_pages_remote_data_source.dart';
import 'package:grodno_sto/src/features/site_pages/data/repositories/site_pages_repository_impl.dart';
import 'package:grodno_sto/src/features/site_pages/domain/entities/site_page.dart';
import 'package:grodno_sto/src/features/site_pages/presentation/bloc/site_pages_bloc.dart';
import 'package:grodno_sto/src/features/site_pages/presentation/pages/site_page_details_page.dart';
import 'package:grodno_sto/src/features/site_pages/presentation/widgets/site_pages_list_section.dart';
import 'package:grodno_sto/src/features/site_settings/presentation/widgets/site_settings_call_button.dart';
import 'package:grodno_sto/src/features/site_settings/presentation/widgets/site_settings_contact_card.dart';

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final apiClient = ApiClient();
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => ServicesBloc(
            repository: ServicesRepositoryImpl(
              remoteDataSource: ServicesRemoteDataSourceImpl(
                apiClient: apiClient,
              ),
            ),
          )..add(const ServicesEvent.load()),
        ),
        BlocProvider(
          create: (_) => SitePagesBloc(
            repository: SitePagesRepositoryImpl(
              remoteDataSource: SitePagesRemoteDataSourceImpl(
                apiClient: apiClient,
              ),
            ),
          )..add(const SitePagesEvent.loadPages(showInServicesOnly: true)),
        ),
      ],
      child: const _ServicesView(),
    );
  }
}

class _ServicesView extends StatelessWidget {
  const _ServicesView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SitePagesBloc, SitePagesState>(
      builder: (context, pagesState) {
        final pages = pagesState.maybeWhen(
          listLoaded: (pages) => pages,
          orElse: () => const <SitePageSummary>[],
        );
        final pageError = pagesState.maybeWhen(
          error: (message) => message,
          orElse: () => null,
        );

        return Scaffold(
          appBar: const CustomAppBar(title: 'Сервисы'),
          body: ListView(
            padding: EdgeInsets.zero,
            children: [
              if (pageError != null) _SitePagesError(message: pageError),
              const SiteSettingsContactCard(),
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 4, 16, 8),
                child: SiteSettingsCallButton(
                  kind: SitePhoneKind.main,
                  prominentLabel: 'Аварийный менеджер',
                ),
              ),
              BlocBuilder<ServicesBloc, ServicesState>(
                builder: (context, state) => state.when(
                  initial: () =>
                      const SizedBox(height: 160, child: _ServicesLoading()),
                  loading: () =>
                      const SizedBox(height: 160, child: _ServicesLoading()),
                  error: (message) => _ServicesError(message: message),
                  ready: (services) => services.isEmpty
                      ? const _ServicesEmpty()
                      : _ServicesList(services: services, pages: pages),
                ),
              ),
              // Остальные активные страницы конструктора (кузовной
              // ремонт, техосмотр, контакты и т.д.): раньше из
              // приложения открывались только страницы центров.
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 16, 16, 4),
                child: Text(
                  'Страницы',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),
              ),
              const SitePagesListSection(
                showInServicesOnly: false,
                excludeShowInServices: true,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ServicesList extends StatelessWidget {
  const _ServicesList({required this.services, required this.pages});

  final List<ServiceCenterModel> services;
  final List<SitePageSummary> pages;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var index = 0; index < services.length; index++) ...[
            if (index > 0) const SizedBox(height: 10),
            _ServiceCenterCardEntry(
              serviceCenter: services[index],
              infoPage: _matchingPage(services[index]),
            ),
          ],
        ],
      ),
    );
  }

  SitePageSummary? _matchingPage(ServiceCenterModel service) {
    final serviceTokens = _brandTokens(service.name);
    if (serviceTokens.isEmpty) return null;

    for (final page in pages) {
      if (page.slug.isNotEmpty &&
          _brandTokens(page.title).any(serviceTokens.contains)) {
        return page;
      }
    }
    return null;
  }

  Set<String> _brandTokens(String value) {
    const genericWords = {
      'авто',
      'автосалон',
      'автосервис',
      'сервис',
      'сервисный',
      'центр',
      'сто',
    };
    return value
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9а-яё]+'), ' ')
        .split(' ')
        .where((token) => token.isNotEmpty && !genericWords.contains(token))
        .toSet();
  }
}

class _ServiceCenterCardEntry extends StatelessWidget {
  const _ServiceCenterCardEntry({
    required this.serviceCenter,
    required this.infoPage,
  });

  final ServiceCenterModel serviceCenter;
  final SitePageSummary? infoPage;

  @override
  Widget build(BuildContext context) => ServiceCenterCard(
    serviceCenter: serviceCenter,
    infoPageTitle: infoPage?.title,
    onInfoTap: infoPage == null
        ? null
        : () => Navigator.of(context).push<void>(
            MaterialPageRoute<void>(
              builder: (_) => SitePageDetailsPage(slug: infoPage!.slug),
            ),
          ),
  );
}

class _SitePagesError extends StatelessWidget {
  const _SitePagesError({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(16),
    child: Row(
      children: [
        Expanded(child: Text(message)),
        IconButton(
          onPressed: () => context.read<SitePagesBloc>().add(
            const SitePagesEvent.loadPages(showInServicesOnly: true),
          ),
          icon: const Icon(Icons.refresh),
          tooltip: 'Повторить',
        ),
      ],
    ),
  );
}

class _ServicesLoading extends StatelessWidget {
  const _ServicesLoading();

  @override
  Widget build(BuildContext context) =>
      const Center(child: CircularProgressIndicator());
}

class _ServicesEmpty extends StatelessWidget {
  const _ServicesEmpty();

  @override
  Widget build(BuildContext context) => const Center(
    child: Padding(
      padding: EdgeInsets.all(24),
      child: Text('Список сервисов пока пуст.', textAlign: TextAlign.center),
    ),
  );
}

class _ServicesError extends StatelessWidget {
  const _ServicesError({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () =>
                context.read<ServicesBloc>().add(const ServicesEvent.load()),
            icon: const Icon(Icons.refresh),
            label: const Text('Повторить'),
          ),
        ],
      ),
    ),
  );
}
