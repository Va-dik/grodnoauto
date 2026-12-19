import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/form_placements/form_placement_service.dart';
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
    final textTheme = Theme.of(context).textTheme;

    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxIsScrolled) => [
        SliverAppBar(
          expandedHeight: screenHeight * 0.24,
          floating: false,
          centerTitle: true,
          flexibleSpace: const FlexibleSpaceBar(background: AppLogo()),
        ),
      ],
      body: SingleChildScrollView(
        child: Column(
          spacing: 12,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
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
            const BrandCarousel(),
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
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: SiteSettingsCallButton(
                kind: SitePhoneKind.main,
                prominentLabel: 'Аварийный менеджер',
              ),
            ),
            const InfoSection(),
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
            const SiteSettingsFooter(),
          ],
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
