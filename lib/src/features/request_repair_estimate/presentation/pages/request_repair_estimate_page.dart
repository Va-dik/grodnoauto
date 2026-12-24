import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/core/presentation/widgets/app_snack_bar/app_snack_bar.dart';
import 'package:image_picker/image_picker.dart';
import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:grodno_sto/src/core/presentation/widgets/fullscreen_image_viewer/fullscreen_image_viewer.dart';
import 'package:grodno_sto/src/features/auth/presentation/widgets/guest_access_page.dart';
import 'package:grodno_sto/src/features/create_new_application_with_car/presentation/widgets/contact_info.dart';
import 'package:grodno_sto/src/features/create_new_application_with_car/presentation/widgets/media_uploader_container.dart';
import 'package:grodno_sto/src/features/create_new_application_with_car/presentation/widgets/problem_description_field.dart';
import 'package:grodno_sto/src/features/create_new_application_with_car/presentation/widgets/submit_button.dart';
import 'package:grodno_sto/src/features/garage/data/datasources/remote/garage_remote_data_source.dart';
import 'package:grodno_sto/src/features/garage/data/repositories/garage_repository_impl.dart';
import 'package:grodno_sto/src/features/garage/domain/entities/garage_car.dart';
import 'package:grodno_sto/src/features/garage/presentation/bloc/garage_bloc.dart';
import 'package:grodno_sto/src/features/orders/data/datasources/remote/orders_remote_datasource.dart';
import 'package:grodno_sto/src/features/orders/data/repositories/orders_repository_impl.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/create_order_input.dart';
import 'package:grodno_sto/src/features/orders/presentation/bloc/orders_bloc.dart';
import 'package:grodno_sto/src/features/profile/presentation/pages/profile_page.dart';

class RequestRepairEstimatePage extends StatelessWidget {
  const RequestRepairEstimatePage({super.key});

  @override
  Widget build(BuildContext context) {
    if (!isAuthenticated(context)) {
      return const GuestAccessPage(
        title: 'Оценка ремонта',
        message: 'Войдите, чтобы отправить заявку на оценку ремонта.',
      );
    }

    final apiClient = ApiClient();
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => GarageBloc(
            repository: GarageRepositoryImpl(
              remoteDataSource: GarageRemoteDataSourceImpl(
                apiClient: apiClient,
              ),
            ),
          )..add(const GarageEvent.loadGarage()),
        ),
        BlocProvider(
          create: (_) => OrdersBloc(
            ordersRepository: OrdersRepositoryImpl(
              remoteDataSource: OrdersRemoteDataSourceImpl(
                apiClient: apiClient,
              ),
            ),
          ),
        ),
      ],
      child: const _RequestRepairEstimateView(),
    );
  }
}

class _RequestRepairEstimateView extends StatefulWidget {
  const _RequestRepairEstimateView();

  @override
  State<_RequestRepairEstimateView> createState() =>
      _RequestRepairEstimateViewState();
}

class _RequestRepairEstimateViewState
    extends State<_RequestRepairEstimateView> {
  final TextEditingController _descriptionController = TextEditingController();
  final Map<String, String?> _carData = {};
  List<XFile> _media = [];
  int? _selectedCarId;
  bool _isEnteringOtherCar = false;

  static const _carFieldLabels = {
    'brand': 'Марка',
    'model': 'Модель',
    'year': 'Год выпуска',
    'mileage': 'Пробег',
    'drive': 'Привод',
    'engineType': 'Тип двигателя',
    'engineVolume': 'Объём двигателя',
    'transmission': 'КПП',
  };

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  void _submit(GarageCar? selectedCar, {required bool isManualCarEntry}) {
    final descriptionParts = <String>[];
    if (isManualCarEntry) {
      descriptionParts.addAll(
        _carData.entries
            .where((entry) => entry.value?.trim().isNotEmpty == true)
            .map(
              (entry) =>
                  '${_carFieldLabels[entry.key]}: ${entry.value!.trim()}',
            ),
      );
    }
    final issue = _descriptionController.text.trim();
    if (issue.isNotEmpty) {
      if (descriptionParts.isNotEmpty) descriptionParts.add('');
      descriptionParts.add('Описание проблемы: $issue');
    }

    context.read<OrdersBloc>().add(
      OrdersEvent.createOrder(
        CreateOrderInput(
          type: 2,
          name: 'Оценка ремонта',
          carId: isManualCarEntry ? null : selectedCar?.id,
          description: descriptionParts.isEmpty
              ? null
              : descriptionParts.join('\n'),
          mediaPaths: _media.map((file) => file.path).toList(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrdersBloc, OrdersState>(
      listenWhen: (previous, current) =>
          current.maybeWhen(created: (_) => true, orElse: () => false),
      listener: (context, state) {
        ScaffoldMessenger.of(context)
            .showSnackBar(AppSnackBar.success('Заявка успешно отправлена.'));
        Navigator.pop(context);
      },
      builder: (context, orderState) {
        final isSubmitting = orderState.maybeWhen(
          submitting: () => true,
          orElse: () => false,
        );
        final error = orderState.maybeWhen(
          error: (message) => message,
          orElse: () => null,
        );

        return Scaffold(
          appBar: const CustomAppBar(title: null),
          body: BlocBuilder<GarageBloc, GarageState>(
            builder: (context, garageState) {
              final cars = garageState.maybeWhen(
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
              final carToSubmit = selectedCar;
              final isGarageLoading = garageState.maybeWhen(
                initial: () => true,
                loading: () => true,
                orElse: () => false,
              );
              final isGarageLoaded = garageState.maybeWhen(
                loaded: (_) => true,
                orElse: () => false,
              );
              final isManualCarEntry =
                  _isEnteringOtherCar || (isGarageLoaded && cars.isEmpty);
              final garageError = garageState.maybeWhen(
                error: (message) => message,
                orElse: () => null,
              );

              return AdaptiveContent(
                maxWidth: AdaptiveLayout.formMaxWidth,
                child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Запросить оценку ремонта',
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Заполните форму, чтобы получить профессиональную оценку стоимости ремонта вашего автомобиля. Опишите проблему, с которой вы столкнулись, приложите фото и видео повреждений или неисправностей. Это поможет нам увидеть суть проблемы и дать наиболее точную оценку.',
                      style: Theme.of(context).textTheme.titleSmall
                          ?.copyWith(height: 1.25),
                    ),
                    const SizedBox(height: 16),
                    ContactInfo(
                      onEditPressed: () => Navigator.push<void>(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => const ProfilePage(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (!_isEnteringOtherCar) ...[
                      Text(
                        'Выберите автомобиль',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const SizedBox(height: 8),
                      if (isGarageLoading)
                        const LinearProgressIndicator(
                          color: Colors.black,
                          backgroundColor: Color.fromRGBO(243, 243, 243, 1),
                        )
                      else if (cars.isNotEmpty)
                        _GarageCarDropdown(
                          cars: cars,
                          selectedCar: selectedCar!,
                          onChanged: (car) {
                            if (car != null) {
                              setState(() => _selectedCarId = car.id);
                            }
                          },
                        )
                      else
                        _GarageEmptyMessage(
                          message:
                              garageError ?? 'В гараже пока нет автомобилей.',
                          onRetry: garageError == null
                              ? null
                              : () => context.read<GarageBloc>().add(
                                  const GarageEvent.loadGarage(),
                                ),
                        ),
                    ],
                    if (!isGarageLoaded || cars.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1D1D1D),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          onPressed: () => setState(
                            () => _isEnteringOtherCar = !_isEnteringOtherCar,
                          ),
                          child: Text(
                            _isEnteringOtherCar
                                ? 'Вернуть автомобиль'
                                : 'Другой автомобиль',
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                        ),
                      ),
                    ],
                    Visibility(
                      visible: isManualCarEntry,
                      maintainState: true,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 20),
                        child: _ManualCarFields(
                          onChanged: (field) => _carData.addAll(field),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    ProblemDescriptionField(
                      hintText: 'Добавьте информацию о возникших проблемах.',
                      controller: _descriptionController,
                      fillColor: Colors.white,
                    ),
                    const SizedBox(height: 16),
                    MediaUploaderContainer(
                      onMediaChanged: (media) {
                        setState(() => _media = media);
                      },
                    ),
                    if (error != null) ...[
                      const SizedBox(height: 12),
                      Text(error, style: const TextStyle(color: Colors.red)),
                    ],
                    const SizedBox(height: 16),
                    SubmitButton(
                      onPressed: isGarageLoading || isSubmitting
                          ? null
                          : () => _submit(
                              carToSubmit,
                              isManualCarEntry: isManualCarEntry,
                            ),
                      isSubmitting: isSubmitting,
                      backgroundColor: const Color(0xFF295EFF),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Как происходит оценка',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Анализ информации: техники изучат описание проблемы, фото и видео.\n\n'
                      'Оценка стоимости: Мы проведем анализ и оценку необходимых ремонтных работ.\n\n'
                      'Сообщение клиенту: В течение 24 часов после отправки заявки мы свяжемся с вами через телефон или электронную почту.\n\n'
                      'Мы предоставим подробную информацию о необходимых действиях и стоимости ремонта, чтобы вы могли принять обоснованное решение.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ));
            },
          ),
        );
      },
    );
  }
}

class _GarageCarDropdown extends StatelessWidget {
  const _GarageCarDropdown({
    required this.cars,
    required this.selectedCar,
    required this.onChanged,
  });

  final List<GarageCar> cars;
  final GarageCar selectedCar;
  final ValueChanged<GarageCar?> onChanged;

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: const Color(0xFFF4F4F4),
      borderRadius: BorderRadius.circular(8),
    ),
    padding: const EdgeInsets.all(8),
    child: DropdownButton<GarageCar>(
      value: selectedCar,
      isExpanded: true,
      // Картинка 54 + две строки текста не влезают в стандартную
      // высоту 48 — на планшете был overflow.
      itemHeight: 64,
      dropdownColor: const Color.fromARGB(255, 247, 247, 247),
      underline: const SizedBox(),
      icon: const Icon(Icons.keyboard_arrow_down),
      selectedItemBuilder: (context) => cars
          .map((car) => _GarageCarLabel(car: car, isSelected: true))
          .toList(),
      items: cars
          .map(
            (car) => DropdownMenuItem<GarageCar>(
              value: car,
              child: _GarageCarLabel(car: car, isSelected: false),
            ),
          )
          .toList(),
      onChanged: onChanged,
    ),
  );
}

class _GarageCarLabel extends StatelessWidget {
  const _GarageCarLabel({required this.car, required this.isSelected});

  final GarageCar car;
  final bool isSelected;

  String _mediaUrl(String path) {
    final uri = Uri.tryParse(path);
    if (uri == null || uri.hasScheme) return path;
    return Uri.parse(ApiUrlsConstant.baseApiUrl).resolveUri(uri).toString();
  }

  String _engineTypeLabel(String value) => switch (value.toUpperCase()) {
    'PETROL' => 'бензин',
    'DIESEL' => 'дизель',
    'GAS' => 'газ',
    'HYBRID' => 'гибрид',
    'ELECTRIC' => 'электро',
    _ => value,
  };

  @override
  Widget build(BuildContext context) {
    final imageUrl = car.media.isEmpty ? null : _mediaUrl(car.media.first);
    final details = [
      if (car.engineVolume != null) '${car.engineVolume} см.куб.',
      if (car.engineType?.isNotEmpty == true) _engineTypeLabel(car.engineType!),
      if (car.enginePower != null) '${car.enginePower} л.с.',
      if (car.engineName?.isNotEmpty == true) car.engineName!,
      if (car.year != null) '${car.year}',
    ].join(', ');

    return Row(
      children: [
        SizedBox(
          width: 82,
          height: 54,
          child: imageUrl == null
              ? Image.asset(
                  'assets/images/garage_cover.png',
                  fit: BoxFit.contain,
                )
              : FullscreenImageTap(
                  imageProvider: NetworkImage(imageUrl),
                  child: Image.network(
                    imageUrl,
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) =>
                        Image.asset('assets/images/garage_cover.png'),
                  ),
                ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                car.displayName.isEmpty ? 'Автомобиль' : car.displayName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: isSelected ? Colors.black : null,
                ),
              ),
              if (details.isNotEmpty)
                Text(
                  details,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: const Color(0xFF989AAB)),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _GarageEmptyMessage extends StatelessWidget {
  const _GarageEmptyMessage({required this.message, this.onRetry});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(child: Text(message)),
      if (onRetry != null)
        TextButton(onPressed: onRetry, child: const Text('Повторить')),
    ],
  );
}

class _ManualCarFields extends StatelessWidget {
  const _ManualCarFields({required this.onChanged});

  final ValueChanged<Map<String, String?>> onChanged;

  @override
  Widget build(BuildContext context) => Column(
    spacing: 12,
    children: [
      _ManualCarTextField(
        field: 'brand',
        label: 'Марка авто*',
        onChanged: onChanged,
      ),
      _ManualCarTextField(
        field: 'model',
        label: 'Модель*',
        onChanged: onChanged,
      ),
      _ManualCarTextField(
        field: 'year',
        label: 'Год выпуска*',
        onChanged: onChanged,
      ),
      _ManualCarTextField(
        field: 'mileage',
        label: 'Пробег',
        onChanged: onChanged,
      ),
      _ManualCarTextField(
        field: 'drive',
        label: 'Привод',
        onChanged: onChanged,
      ),
      _ManualCarTextField(
        field: 'engineType',
        label: 'Тип двигателя',
        onChanged: onChanged,
      ),
      _ManualCarTextField(
        field: 'engineVolume',
        label: 'Объём двигателя',
        onChanged: onChanged,
      ),
      _ManualCarTextField(
        field: 'transmission',
        label: 'КПП',
        onChanged: onChanged,
      ),
    ],
  );
}

class _ManualCarTextField extends StatelessWidget {
  const _ManualCarTextField({
    required this.field,
    required this.label,
    required this.onChanged,
  });

  final String field;
  final String label;
  final ValueChanged<Map<String, String?>> onChanged;

  @override
  Widget build(BuildContext context) => TextField(
    onChanged: (value) => onChanged({field: value}),
    decoration: InputDecoration(labelText: label),
  );
}
