import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/form_placements/form_placement_service.dart';
import 'package:grodno_sto/src/core/presentation/utils/app_link_handler.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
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
    final screenSize = MediaQuery.of(context).size;
    final isTablet = AdaptiveLayout.isTablet(context);
    // На планшете размеры от ширины контентной колонки (не шире 840),
    // а не всего экрана: иначе на 1366 px кнопки расползаются.
    final contentWidth =
        math.min(screenSize.width, AdaptiveLayout.contentMaxWidth);
    final containerWidth =
        isTablet ? contentWidth * 0.3 : screenSize.height * 0.2;
    final containerHeight =
        isTablet ? 150.0 : screenSize.height * 0.09;
    final textTheme = Theme.of(context).textTheme;

    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxIsScrolled) => [
        SliverAppBar(
          // На планшете шапка выше: сверху нужен воздух, как на
          // телефоне, а не логотип вплотную к статус-бару.
          expandedHeight: isTablet
              ? math.min(400.0, math.max(280.0, screenSize.height * 0.3))
              : screenSize.height * 0.24,
          floating: false,
          centerTitle: true,
          flexibleSpace: FlexibleSpaceBar(
            // Явный отступ сверху: без него логотип просто рос
            // вместе с шапкой и оставался вплотную к верху.
            background: Padding(
              padding: EdgeInsets.only(top: isTablet ? 48 : 0), 
              child: const AppLogo(),
            ),
          ), 
        ),
      ],
      body: SingleChildScrollView(
        child: Column(
          spacing: 12,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Отступ баннера записи от надписи логотипа: на
            // планшете больше, как на телефоне по пропорциям.
            SizedBox(height: isTablet ? 51 : 8), 
            AdaptiveContent(
              child: Padding(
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
            )),
            const BrandCarousel(),
            AdaptiveContent(
              child: Padding(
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
            )),
            const AdaptiveContent(
              child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: SiteSettingsCallButton(
                kind: SitePhoneKind.main,
                prominentLabel: 'Аварийный менеджер',
              ),
            )),
            const InfoSection(),
            AdaptiveContent(
              child: Padding(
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
            )),
            // Нижние картинки на планшете не растягиваем на всю
            // ширину экрана — та же колонка, что у статей.
            const AdaptiveContent(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Image(
                  image: AssetImage('assets/images/main_services_image.png'),
                ),
              ),
            ),
            const AdaptiveContent(
              child: Padding(
                padding: EdgeInsets.only(bottom: 16, left: 16, right: 16),
                child: Image(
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
            onPressed: () =>
                const AppLinkHandler().open(context, config.formUrl!.trim()),
            child: Text(
              'Записаться на СТО',
              style: TextTheme.of(context).bodySmall,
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
