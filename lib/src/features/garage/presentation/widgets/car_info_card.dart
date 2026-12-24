import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/core/presentation/widgets/fullscreen_image_viewer/fullscreen_image_viewer.dart';
import 'package:grodno_sto/src/features/garage/domain/entities/garage_car.dart';
import 'package:grodno_sto/src/features/garage/presentation/bloc/garage_bloc.dart';
import 'package:grodno_sto/src/features/garage/presentation/bloc/garage_car_details_bloc.dart';
import 'package:grodno_sto/src/features/garage/presentation/pages/details_about_car_page.dart';
import 'package:grodno_sto/src/features/garage/presentation/utils/garage_date_formatter.dart';
import 'package:grodno_sto/src/features/services/presentation/pages/service_appointment_page.dart';

class CarInfoCard extends StatelessWidget {
  const CarInfoCard({super.key, required this.car});

  final GarageCar car;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    const dateFormatter = GarageDateFormatter();
    final engineDetails = car.engineDetails;
    final imageUrl = car.media.isEmpty ? null : _mediaUrl(car.media.first);
    final isTablet = AdaptiveLayout.isTablet(context);
    return Card( 
      elevation: 4,
      color: const Color(0xFFF4F4F4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: EdgeInsets.all(isTablet ? 24 : 16), 
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: isTablet ? 200 : 95,
                  height: isTablet ? 120 : 60, 
                  child: imageUrl == null
                      ? Image.asset('assets/images/garage_cover.png')
                      : FullscreenImageTap(
                          imageProvider: NetworkImage(imageUrl),
                          child: Image.network(
                            imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => Image.asset(
                              'assets/images/garage_cover.png',
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        car.displayName.isEmpty
                            ? 'Автомобиль'
                            : car.displayName,
                        style: textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (engineDetails.isNotEmpty)
                        Text(engineDetails, style: textTheme.bodySmall),
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Wrap(
                          spacing: 12,
                          children: [
                            Text('VIN-номер:', style: textTheme.bodySmall),
                            Text(
                              car.vin ?? 'Не указан',
                              style: textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Пробег:',
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      car.mileage == null ? 'Не указан' : '${car.mileage} км',
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Последний осмотр:',
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      dateFormatter.format(car.lastInspectionDate) ??
                          'Не указан',
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              spacing: 8,
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      final repository = context.read<GarageBloc>().repository;
                      Navigator.push<bool>(
                        context,
                        MaterialPageRoute<bool>(
                          builder: (_) => BlocProvider(
                            create: (_) =>
                                GarageCarDetailsBloc(repository: repository)
                                  ..add(GarageCarDetailsEvent.loadCar(car.id)),
                            child: const DetailsAboutCarPage(),
                          ),
                        ),
                      ).then((wasChanged) {
                        if (wasChanged == true && context.mounted) {
                          context.read<GarageBloc>().add(
                            const GarageEvent.loadGarage(),
                          );
                        }
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      fixedSize: Size(150, isTablet ? 56 : 40), 
                      side: BorderSide.none,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      backgroundColor: Colors.white,
                    ),
                    child: Text(
                      'Подробности',
                      style: textTheme.titleSmall?.copyWith(letterSpacing: 0),
                    ),
                  ),
                ),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.push<void>(
                      context,
                      MaterialPageRoute<void>(
                        builder: (_) =>
                            ServiceAppointmentPage(selectedCar: car),
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      fixedSize: Size(200, isTablet ? 56 : 40), 
                      side: BorderSide.none,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'Записаться на СТО',
                      style: textTheme.bodyLarge?.copyWith(
                        color: Colors.white,
                        letterSpacing: 0,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _mediaUrl(String path) {
    final uri = Uri.tryParse(path);
    if (uri == null || uri.hasScheme) return path;
    return Uri.parse(ApiUrlsConstant.baseApiUrl).resolveUri(uri).toString();
  }
}
