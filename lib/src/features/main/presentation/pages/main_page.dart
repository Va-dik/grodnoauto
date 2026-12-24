import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/form_placements/form_placement_service.dart';
import 'package:grodno_sto/src/core/presentation/utils/app_link_handler.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/core/presentation/widgets/navigation_widget/app_logo/app_logo.dart';
import 'package:grodno_sto/src/features/catalog/presentation/pages/catalog_page.dart';
import 'package:grodno_sto/src/features/catalog/presentation/widgets/brand_carousel.dart';
import 'package:grodno_sto/src/features/garage/data/datasources/remote/garage_remote_data_source.dart';
import 'package:grodno_sto/src/features/garage/data/repositories/garage_repository_impl.dart';
import 'package:grodno_sto/src/features/garage/domain/entities/garage_car.dart';
import 'package:grodno_sto/src/features/info/presentation/widgets/info_section.dart';
import 'package:grodno_sto/src/features/main/presentation/widgets/actions_panel/actions_panel.dart';
import 'package:grodno_sto/src/features/main/presentation/widgets/banners/service_request_banner/service_request_banner.dart';
import 'package:grodno_sto/src/features/services/presentation/pages/service_appointment_page.dart';
import 'package:grodno_sto/src/features/services/presentation/pages/services_page.dart';
import 'package:grodno_sto/src/features/auth/presentation/bloc/sms_auth_bloc.dart';
import 'package:grodno_sto/src/features/auth/presentation/widgets/guest_access_page.dart';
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

    final screenSize = MediaQuery.sizeOf(context);
    final isTablet = AdaptiveLayout.isTabletWidth(screenSize.width);
    final pagePadding = AdaptiveLayout.pagePadding(context);

    // Высоты и иллюстрации рассчитываются от ширины, но ограничены,
    // чтобы не разрастаться на больших планшетах.
    final containerWidth = (screenSize.width * (isTablet ? 0.28 : 0.36))
        .clamp(112.0, 260.0)
        .toDouble();
    final containerHeight = (isTablet
            ? screenSize.width * 0.20
            : screenSize.height * 0.09)
        .clamp(88.0, 156.0)
        .toDouble();
    final headerHeight = (screenSize.height * (isTablet ? 0.28 : 0.24))
        .clamp(180.0, 340.0)
        .toDouble();

    final textTheme = Theme.of(context).textTheme;

    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxIsScrolled) => [
        SliverAppBar(
          expandedHeight: headerHeight,
          floating: false,
          centerTitle: true,
          flexibleSpace: FlexibleSpaceBar(
            background: Padding(
              padding: EdgeInsets.only(top: isTablet ? 24 : 0),
              child: const AppLogo(),
            ),
          ),
        ),
      ],
      body: AdaptiveContent(
        maxWidth: AdaptiveLayout.applicationMaxWidth,
        child: SingleChildScrollView(
          child: Column(
            spacing: 12,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: isTablet ? 16 : 8),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: pagePadding),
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
              const BrandCarousel(),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: pagePadding),
                child: ActionsPanel(
                  containerWidth: containerWidth,
                  containerHeight: containerHeight,
                  onServicesPressed: () => Navigator.push<void>(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => const ServicesPage(),
                    ),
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
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: pagePadding),
                child: const SiteSettingsCallButton(
                  kind: SitePhoneKind.main,
                  prominentLabel: 'Аварийный менеджер',
                ),
              ),
              const InfoSection(),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: pagePadding),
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
              AdaptiveContent(
                child: Padding(
                  padding: EdgeInsets.all(pagePadding),
                  child: const Image(
                    image: AssetImage('assets/images/main_services_image.png'),
                  ),
                ),
              ),
              AdaptiveContent(
                child: Padding(
                  padding: EdgeInsets.only(
                    bottom: 16,
                    left: pagePadding,
                    right: pagePadding,
                  ),
                  child: const Image(
                    image: AssetImage(
                      'assets/images/services_container_image.png',
                    ),
                  ),
                ),
              ),
              const SiteSettingsFooter(),
            ],
          ),
        ),
      ),
    );
  }
}

/// Гость и запись на СТО: Bitrix-форма размещения открывается без
/// входа, нативная — прежняя панель входа, выключенная — ничего.
class _GuestServiceBooking extends StatelessWidget {
  const _GuestServiceBooking();

  @override
  Widget build(BuildContext context) => FutureBuilder<FormPlacementConfig?>(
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
                child: Text(
                  'Записаться на СТО',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            );
          }
          return const GuestAccessPanel(
            message: 'Войдите, чтобы записаться и использовать свой гараж.',
          );
        },
      );
}
