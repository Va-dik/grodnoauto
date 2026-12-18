import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/form_placements/form_placement_service.dart';
import 'package:grodno_sto/src/core/data/services/home_config/home_config_service.dart';
import 'package:grodno_sto/src/core/presentation/utils/app_link_handler.dart';
import 'package:grodno_sto/src/core/presentation/widgets/navigation_widget/app_logo/app_logo.dart';
import 'package:grodno_sto/src/features/catalog/presentation/widgets/brand_carousel.dart';
import 'package:grodno_sto/src/features/garage/data/datasources/remote/garage_remote_data_source.dart';
import 'package:grodno_sto/src/features/garage/data/repositories/garage_repository_impl.dart';
import 'package:grodno_sto/src/features/garage/domain/entities/garage_car.dart';
import 'package:grodno_sto/src/features/info/presentation/widgets/info_section.dart';
import 'package:grodno_sto/src/features/main/presentation/widgets/actions_panel/actions_panel.dart';
import 'package:grodno_sto/src/features/main/presentation/widgets/banners/service_request_banner/service_request_banner.dart';
import 'package:grodno_sto/src/features/catalog/presentation/pages/catalog_page.dart';
import 'package:grodno_sto/src/features/services/presentation/pages/services_page.dart';
import 'package:grodno_sto/src/features/services/presentation/pages/service_appointment_page.dart';
import 'package:grodno_sto/src/features/auth/presentation/bloc/sms_auth_bloc.dart';
import 'package:grodno_sto/src/features/auth/presentation/widgets/guest_access_page.dart';
import 'package:grodno_sto/src/features/site_pages/presentation/pages/site_page_details_page.dart';
import 'package:grodno_sto/src/features/site_pages/presentation/widgets/site_page_html.dart';
import 'package:grodno_sto/src/features/site_pages/presentation/widgets/site_page_utils.dart';
import 'package:grodno_sto/src/features/site_pages/presentation/widgets/site_pages_list_section.dart';
import 'package:grodno_sto/src/features/site_settings/presentation/widgets/site_settings_call_button.dart';
import 'package:grodno_sto/src/features/site_settings/presentation/widgets/site_settings_footer.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isGuest = context.select<SmsAuthBloc, bool>(
      (bloc) =>
          bloc.state.maybeWhen(authenticated: (_) => false, orElse: () => true),
    );
    final screenHeight = MediaQuery.of(context).size.height;
    final containerWidth = screenHeight * 0.2;
    final containerHeight = screenHeight * 0.09;

    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxIsScrolled) => [
        SliverAppBar(
          expandedHeight: screenHeight * 0.24,
          floating: false,
          centerTitle: true,
          flexibleSpace: const FlexibleSpaceBar(background: AppLogo()),
        ),
      ],
      // Секции главной из админки сайта (GET /api/home). API
      // недоступен — sections == null и главная прежняя статичная.
      body: FutureBuilder<List<HomeSection>?>(
        future: HomeConfigService.instance.sections(),
        builder: (context, snapshot) => SingleChildScrollView(
          child: _content(
            context,
            isGuest: isGuest,
            sections: snapshot.data,
            containerWidth: containerWidth,
            containerHeight: containerHeight,
          ),
        ),
      ),
    );
  }

  Widget _content(
    BuildContext context, {
    required bool isGuest,
    required List<HomeSection>? sections,
    required double containerWidth,
    required double containerHeight,
  }) {
    final promo = sections?.section('promo');
    final advantages = sections?.section('advantages');
    final fastServices = sections?.section('fast_services');
    final bodies = sections?.section('bodies');
    final description = sections?.section('home_description');
    final showPromo = sections == null || promo != null;
    final showBrands = sections == null || sections.section('brands') != null;

    return Column(
      spacing: 12,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (showPromo) ...[
          if (promo != null) _PromoText(section: promo),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: isGuest
                ? const _GuestServiceBooking()
                : FormPlacementVisibility(
                    placementKey: 'service_booking',
                    child: ServiceRequestBanner(
                      garageRepository: GarageRepositoryImpl(
                        remoteDataSource: GarageRemoteDataSourceImpl(
                          apiClient: ApiClient(),
                        ),
                      ),
                      onPressed: (GarageCar? car) => openFormPlacement(
                        context,
                        key: 'service_booking',
                        nativeBuilder: (_) => ServiceAppointmentPage(
                          selectedCar: car,
                          placementKey: 'service_booking',
                        ),
                      ),
                    ),
                  ),
          ),
        ],
        if (showBrands) const BrandCarousel(),
        if (sections == null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ActionsPanel(
              containerWidth: containerWidth,
              containerHeight: containerHeight,
              onServicesPressed: () => Navigator.push<void>(
                context,
                MaterialPageRoute<void>(builder: (_) => const ServicesPage()),
              ),
              onNewCarsPressed: () => Navigator.push<void>(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => const CatalogPage(
                    categorySlug: 'novye-avto',
                    categoryName: 'Новые автомобили',
                  ),
                ),
              ),
              onUsedCarsPressed: () => Navigator.push<void>(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => const CatalogPage(
                    categorySlug: 'avto-s-probegom',
                    categoryName: 'Автомобили с пробегом',
                  ),
                ),
              ),
            ),
          )
        else if (fastServices != null)
          _FastServices(section: fastServices),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: SiteSettingsCallButton(
            kind: SitePhoneKind.main,
            prominentLabel: 'Аварийный менеджер',
          ),
        ),
        const InfoSection(),
        if (bodies != null) _Bodies(section: bodies),
        if (sections == null)
          const _StaticAdvantages()
        else if (advantages != null)
          _Advantages(section: advantages),
        if (description != null)
          SitePageHtml(
            html: description.data['html']?.toString() ?? '',
            onTapUrl: (url) => const AppLinkHandler().open(context, url),
          ),
        // Все активные страницы конструктора, кроме сервисных
        // центров (они карточками в «Сервисах»): содержимое
        // конструктора должно быть достижимо из приложения.
        Padding(
          padding: const EdgeInsets.only(left: 16, top: 8),
          child: Text(
            'Страницы',
            style: Theme.of(
              context,
            ).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
        const SitePagesListSection(
          showInServicesOnly: false,
          excludeShowInServices: true,
        ),
        const SiteSettingsFooter(),
      ],
    );
  }
}

/// Гость и запись на СТО: Bitrix-форма размещения открывается без
/// входа, нативная — прежняя панель входа, выключенная — ничего.
class _GuestServiceBooking extends StatelessWidget {
  const _GuestServiceBooking();

  @override
  Widget build(BuildContext context) =>
      FutureBuilder<FormPlacementConfig?>(
        future: FormPlacementService.instance.config('service_booking'),
        builder: (context, snapshot) {
          final config = snapshot.data;
          if (config != null && !config.isActive) {
            return const SizedBox.shrink();
          }
          if (config != null && config.opensBitrix) {
            return SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => const AppLinkHandler().open(
                  context,
                  config.formUrl!.trim(),
                ),
                child: const Text('Записаться на СТО'),
              ),
            );
          }
          return const GuestAccessPanel(
            message: 'Войдите, чтобы записаться и использовать свой гараж.',
          );
        },
      );
}

class _PromoText extends StatelessWidget {
  const _PromoText({required this.section});

  final HomeSection section;

  @override
  Widget build(BuildContext context) {
    final title = section.data['title']?.toString().trim() ?? '';
    final subtitle = section.data['subtitle']?.toString().trim() ?? '';
    if (title.isEmpty && subtitle.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title.isNotEmpty)
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
          if (subtitle.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(subtitle, style: Theme.of(context).textTheme.bodyLarge),
          ],
        ],
      ),
    );
  }
}

class _FastServices extends StatelessWidget {
  const _FastServices({required this.section});

  final HomeSection section;

  @override
  Widget build(BuildContext context) {
    final items = _items(section.data['items']);
    if (items.isEmpty) return const SizedBox.shrink();
    return SizedBox(
      height: 104,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final item = items[index];
          final title = item['title']?.toString() ?? '';
          final imageUrl = const SitePageUrlResolver().resolveImage(
            item['image']?.toString(),
          );
          return SizedBox(
            width: 132,
            child: OutlinedButton(
              onPressed: () => _open(context, item['link']?.toString() ?? ''),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.all(8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (imageUrl != null)
                    CachedNetworkImage(
                      imageUrl: imageUrl,
                      height: 40,
                      fit: BoxFit.contain,
                      errorWidget: (_, _, _) =>
                          const Icon(Icons.directions_car_outlined),
                    )
                  else
                    const Icon(Icons.directions_car_outlined),
                  const SizedBox(height: 6),
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _open(BuildContext context, String link) {
    final trimmed = link.trim();
    // Пустая ссылка в админке = кнопка «Запись на СТО».
    if (trimmed.isEmpty) {
      openFormPlacement(
        context,
        key: 'service_booking',
        nativeBuilder: (_) =>
            const ServiceAppointmentPage(placementKey: 'service_booking'),
      );
      return;
    }
    if (trimmed == '/catalog') {
      Navigator.push<void>(
        context,
        MaterialPageRoute<void>(builder: (_) => const CatalogPage()),
      );
      return;
    }
    final slug = trimmed.replaceAll(RegExp(r'^/+|/+$'), '');
    if (!slug.contains('/') && !slug.contains('?')) {
      Navigator.push<void>(
        context,
        MaterialPageRoute<void>(
          builder: (_) => SitePageDetailsPage(slug: slug),
        ),
      );
      return;
    }
    const AppLinkHandler().open(context, trimmed);
  }
}

class _Bodies extends StatelessWidget {
  const _Bodies({required this.section});

  final HomeSection section;

  @override
  Widget build(BuildContext context) {
    final items = _items(section.data['items']);
    if (items.isEmpty) return const SizedBox.shrink();
    final title = section.data['title']?.toString().trim() ?? '';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
        const SizedBox(height: 8),
        SizedBox(
          height: 96,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final item = items[index];
              final imageUrl = const SitePageUrlResolver().resolveImage(
                item['image']?.toString(),
              );
              return SizedBox(
                width: 124,
                child: OutlinedButton(
                  onPressed: () => const AppLinkHandler().open(
                    context,
                    item['link']?.toString() ?? '',
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.all(8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (imageUrl != null)
                        CachedNetworkImage(
                          imageUrl: imageUrl,
                          height: 38,
                          fit: BoxFit.contain,
                          errorWidget: (_, _, _) =>
                              const Icon(Icons.directions_car_outlined),
                        ),
                      const SizedBox(height: 4),
                      Text(
                        item['title']?.toString() ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _Advantages extends StatelessWidget {
  const _Advantages({required this.section});

  final HomeSection section;

  @override
  Widget build(BuildContext context) {
    final title = section.data['title']?.toString().trim() ?? '';
    final subtitle = section.data['subtitle']?.toString().trim() ?? '';
    final imageUrl = const SitePageUrlResolver().resolveImage(
      section.data['image']?.toString(),
    );
    final items = _items(section.data['sections']);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (title.isNotEmpty)
                Text(
                  title,
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              if (subtitle.isNotEmpty)
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
            ],
          ),
        ),
        if (imageUrl != null)
          Padding(
            padding: const EdgeInsets.all(16),
            child: CachedNetworkImage(
              imageUrl: imageUrl,
              fit: BoxFit.cover,
              errorWidget: (_, _, _) => const SizedBox.shrink(),
            ),
          ),
        for (final item in items)
          ListTile(
            leading: _itemImage(item['image']?.toString()),
            title: Text(item['title']?.toString() ?? ''),
            subtitle: Text(item['text']?.toString() ?? ''),
          ),
      ],
    );
  }

  Widget _itemImage(String? image) {
    final imageUrl = const SitePageUrlResolver().resolveImage(image);
    if (imageUrl == null) return const Icon(Icons.business_outlined);
    return CachedNetworkImage(
      imageUrl: imageUrl,
      width: 48,
      height: 48,
      fit: BoxFit.cover,
      errorWidget: (_, _, _) => const Icon(Icons.business_outlined),
    );
  }
}

class _StaticAdvantages extends StatelessWidget {
  const _StaticAdvantages();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Автоцентр полного цикла',
                style: textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                'все услуги для вашего автомобиля',
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Image.asset('assets/images/main_services_image.png'),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 16, left: 16, right: 16),
          child: Image.asset('assets/images/services_container_image.png'),
        ),
      ],
    );
  }
}

List<Map<String, dynamic>> _items(Object? raw) {
  if (raw is! List) return const [];
  return raw
      .whereType<Map>()
      .map((item) => Map<String, dynamic>.from(item))
      .toList();
}
