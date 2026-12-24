import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/features/garage/domain/entities/garage_car.dart';
import 'package:grodno_sto/src/features/garage/domain/repositories/garage_repository.dart';
import 'package:grodno_sto/src/features/garage/presentation/bloc/garage_bloc.dart';

class ServiceRequestBanner extends StatelessWidget {
  const ServiceRequestBanner({
    super.key,
    required this.garageRepository,
    required this.onPressed,
  });

  final GarageRepository garageRepository;
  final ValueChanged<GarageCar?> onPressed;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          GarageBloc(repository: garageRepository)
            ..add(const GarageEvent.loadGarage()),
      child: _ServiceRequestBannerView(onPressed: onPressed),
    );
  }
}

class _ServiceRequestBannerView extends StatefulWidget {
  const _ServiceRequestBannerView({required this.onPressed});

  final ValueChanged<GarageCar?> onPressed;

  @override
  State<_ServiceRequestBannerView> createState() =>
      _ServiceRequestBannerViewState();
}

class _ServiceRequestBannerViewState extends State<_ServiceRequestBannerView> {
  int? _selectedCarId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GarageBloc, GarageState>(
      builder: (context, state) {
        final cars = state.maybeWhen(
          loaded: (cars) => cars,
          orElse: () => const <GarageCar>[],
        );
        GarageCar? selectedCar;
        if (cars.isNotEmpty) {
          selectedCar = cars.first;
          for (final car in cars) {
            if (car.id == _selectedCarId) {
              selectedCar = car;
              break;
            }
          }
        }
        final carToBook = selectedCar;
        final isLoading = state.maybeWhen(
          loading: () => true,
          initial: () => true,
          orElse: () => false,
        );
        final errorMessage = state.maybeWhen(
          error: (message) => message,
          orElse: () => null,
        );
        // Гараж загрузился и пуст: одна кнопка записи на всю ширину,
        // форма открывается без автомобиля. Во время загрузки и при
        // ошибке вид прежний (спиннер / повтор), кнопка не мелькает.
        final isLoadedEmpty =
            state.maybeWhen(loaded: (_) => true, orElse: () => false) &&
            cars.isEmpty;
        // Одна высота баннера в обоих состояниях, но разная для
        // телефона и планшета: подписи в две строки (кнопка слева
        // и название + VIN справа) должны помещаться с запасом,
        // а на широком экране баннер не должен выглядеть тонкой
        // полоской. Высота масштабируется вместе с системным
        // размером шрифта, иначе при крупном шрифте текст обрежется.
        final headlineStyle = Theme.of(context).textTheme.headlineSmall;
        final isTablet = AdaptiveLayout.isTablet(context);
        final bannerHeight = MediaQuery.textScalerOf(
          context,
        ).scale(isTablet ? 76 : 64);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Одна высота баннера в обоих состояниях: с машиной
            // и без неё баннер не должен прыгать по размеру.
            SizedBox(
              height: bannerHeight,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (isLoadedEmpty)
                    Expanded(
                      child: SizedBox(
                        height: bannerHeight,
                        child: CupertinoButton(
                          sizeStyle: CupertinoButtonSize.large,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          borderRadius: BorderRadius.circular(16),
                          onPressed: () => widget.onPressed(null),
                          color: const Color(0xFF295EFF),
                          child: Text(
                            'Записаться на СТО',
                            textAlign: TextAlign.center,
                            style: headlineStyle?.copyWith(
                              color: const Color.fromARGB(255, 255, 255, 255),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    )
                  else ...[
                    CupertinoButton(
                      sizeStyle: CupertinoButtonSize.large,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      borderRadius: const BorderRadius.horizontal(
                        left: Radius.circular(16),
                      ),
                      onPressed: carToBook == null
                          ? null
                          : () => widget.onPressed(carToBook),
                      color: const Color(0xFF295EFF),
                      child: Text(
                        'Записаться\nна СТО',
                        style: headlineStyle
                            ?.copyWith(
                              color: cars.isEmpty
                                  ? const Color.fromARGB(255, 193, 192, 192)
                                  : const Color.fromARGB(255, 255, 255, 255),
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Color(0xFF1E1E1E),
                          borderRadius: BorderRadius.horizontal(
                            right: Radius.circular(16),
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                        ),
                        child: isLoading
                            ? const Center(
                                child: SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                ),
                              )
                            : selectedCar == null
                            ? Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  'Нет автомобилей в гараже',
                                  style: Theme.of(context).textTheme.bodyLarge
                                      ?.copyWith(color: Colors.white),
                                ),
                              )
                            : DropdownButton<GarageCar>(
                                value: selectedCar,
                                isExpanded: true,
                                // Высота пункта равна высоте баннера:
                                // подпись в две строки (название + VIN)
                                // иначе не помещается и даёт overflow.
                                itemHeight: bannerHeight,
                                underline: const SizedBox(),
                                dropdownColor: const Color(0xFF1E1E1E),
                                icon: const Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  color: Colors.white,
                                ),
                                selectedItemBuilder: (context) => cars
                                    .map((car) => _SelectedCarLabel(car: car))
                                    .toList(),
                                items: cars
                                    .map(
                                      (car) => DropdownMenuItem<GarageCar>(
                                        value: car,
                                        child: _CarMenuItem(car: car),
                                      ),
                                    )
                                    .toList(),
                                onChanged: (car) {
                                  if (car != null) {
                                    setState(() => _selectedCarId = car.id);
                                  }
                                },
                              ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (errorMessage != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        errorMessage,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                    TextButton(
                      onPressed: () => context.read<GarageBloc>().add(
                        const GarageEvent.loadGarage(),
                      ),
                      child: const Text('Повторить'),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

class _SelectedCarLabel extends StatelessWidget {
  const _SelectedCarLabel({required this.car});

  final GarageCar car;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.centerLeft,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          car.displayName.isEmpty ? 'Автомобиль' : car.displayName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.titleLarge
              ?.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
        ),
        if (car.vin?.trim().isNotEmpty == true)
          Text(
            car.vin!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(color: Colors.white),
          ),
      ],
    ),
  );
}

class _CarMenuItem extends StatelessWidget {
  const _CarMenuItem({required this.car});

  final GarageCar car;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      Text(
        car.displayName.isEmpty ? 'Автомобиль' : car.displayName,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.bodyLarge
            ?.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
      ),
      if (car.vin?.trim().isNotEmpty == true)
        Text(
          'VIN: ${car.vin}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(color: Colors.white),
        ),
    ],
  );
}
