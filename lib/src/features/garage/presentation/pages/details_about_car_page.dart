import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/presentation/widgets/app_snack_bar/app_snack_bar.dart';
import 'package:grodno_sto/src/core/components/style/buttons_style/dialog_action_button_style.dart';
import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:grodno_sto/src/features/catalog/presentation/widgets/photo_carousel/photo_carousel.dart';
import 'package:grodno_sto/src/features/garage/domain/entities/garage_car.dart';
import 'package:grodno_sto/src/features/garage/domain/entities/garage_car_update_input.dart';
import 'package:grodno_sto/src/features/garage/presentation/bloc/garage_car_details_bloc.dart';
import 'package:grodno_sto/src/features/garage/presentation/widgets/action_button.dart';
import 'package:grodno_sto/src/features/garage/presentation/widgets/car_specs_table.dart';
import 'package:grodno_sto/src/features/garage/presentation/widgets/mileage_info.dart';
import 'package:grodno_sto/src/features/garage/presentation/widgets/service_history.dart';
import 'package:grodno_sto/src/features/garage/presentation/utils/garage_date_formatter.dart';

class DetailsAboutCarPage extends StatelessWidget {
  const DetailsAboutCarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: null),
      body: BlocConsumer<GarageCarDetailsBloc, GarageCarDetailsState>(
        // Эффекты только при изменении message/isDeleted: повторный
        // loaded (например, toggle isBusy) не должен повторно показывать
        // snackbar и повторно делать Navigator.pop.
        listenWhen: (previous, current) =>
            _effectOf(previous) != _effectOf(current),
        listener: (context, state) {
          state.maybeWhen(
            loaded: (_, message, _, isDeleted, _, _, _, _, _) {
              if (message != null) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(AppSnackBar.custom(message: message));
              }
              if (isDeleted) Navigator.pop(context, true);
            },
            orElse: () {},
          );
        },
        builder: (context, state) => state.when(
          initial: () => const Center(child: CircularProgressIndicator()),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (message) => _DetailsError(message: message),
          loaded: (car, _, isBusy, _, _, _, _, _, _) => _CarDetailsContent(
            car: car,
            isBusy: isBusy,
            onEdit: () => _editCar(context, car),
            onDelete: () => _deleteCar(context, car.id),
          ),
        ),
      ),
    );
  }

  static (String?, bool) _effectOf(GarageCarDetailsState state) =>
      state.maybeWhen(
        loaded: (_, message, _, isDeleted, _, _, _, _, _) =>
            (message, isDeleted),
        orElse: () => (null, false),
      );

  Future<void> _editCar(BuildContext context, GarageCar car) async {
    final input = await showDialog<GarageCarUpdateInput>(
      context: context,
      builder: (_) => _EditCarDialog(car: car),
    );
    if (input == null || !context.mounted) return;
    context.read<GarageCarDetailsBloc>().add(
      GarageCarDetailsEvent.updateCar(input),
    );
  }

  Future<void> _deleteCar(BuildContext context, int id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Удалить автомобиль?'),
        content: const Text('Автомобиль будет удалён из вашего гаража.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            style: DialogActionButtonStyle.secondaryText,
            child: const Text('Отмена'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: DialogActionButtonStyle.primaryFilled,
            child: const Text('Удалить'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    context.read<GarageCarDetailsBloc>().add(
      GarageCarDetailsEvent.deleteCar(id),
    );
  }
}

class _CarDetailsContent extends StatelessWidget {
  const _CarDetailsContent({
    required this.car,
    required this.isBusy,
    required this.onEdit,
    required this.onDelete,
  });

  final GarageCar car;
  final bool isBusy;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    const dateFormatter = GarageDateFormatter();
    final imageUrls = car.media.map(_mediaUrl).toList();
    final specs = <(String, String)>[
      if (car.vin?.isNotEmpty == true) ('VIN-номер', car.vin!),
      if (car.registrationNumber?.isNotEmpty == true)
        ('Государственный номер', car.registrationNumber!),
      if (car.year != null) ('Год выпуска', '${car.year}'),
      if (car.engineVolume != null)
        ('Объём двигателя', '${car.engineVolume} л'),
      if (car.engineType?.isNotEmpty == true)
        ('Тип двигателя', _engineTypeLabel(car.engineType!)),
      if (car.enginePower != null) ('Мощность', '${car.enginePower} л.с.'),
      if (car.engineName?.isNotEmpty == true) ('Двигатель', car.engineName!),
      if (car.drive?.isNotEmpty == true) ('Привод', _driveLabel(car.drive!)),
      if (car.transmission?.isNotEmpty == true)
        ('Коробка передач', _transmissionLabel(car.transmission!)),
      if (car.color?.isNotEmpty == true) ('Цвет', car.color!),
      if (car.oilChangeDate?.isNotEmpty == true)
        (
          'Замена масла',
          dateFormatter.format(car.oilChangeDate) ?? car.oilChangeDate!,
        ),
      if (car.technicalInspectionDate?.isNotEmpty == true)
        (
          'Техосмотр',
          dateFormatter.format(car.technicalInspectionDate) ??
              car.technicalInspectionDate!,
        ),
      if (car.bodyType != null) ('Тип кузова', _bodyTypeLabel(car.bodyType!)),
      // extraData выводим с фильтром: габариты в гараже не показываем
      // (решение заказчицы), служебные ключи пользователю не нужны.
      ...?car.extraData?.entries
          .where(
            (entry) =>
                (entry.value is String || entry.value is num) &&
                !RegExp(
                  r'dimension|length|width|height|wheelbase|габарит|длина|ширина|высота|колёсная|колесная',
                  caseSensitive: false,
                ).hasMatch(entry.key),
          )
          .map((entry) => (entry.key, '${entry.value}')),
    ];

    return AdaptiveContent(
      child: SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: AdaptiveLayout.isTablet(context) ? 24 : 12,
        vertical: 16,
      ),
      child: Column(
        spacing: 16,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            car.displayName.isEmpty ? 'Автомобиль' : car.displayName,
            style: textTheme.headlineLarge,
          ),
          SizedBox(
            height: context.adaptive<double>(
              compact: 200,
              medium: 300,
              expanded: 360,
              large: 420,
            ),
            child: imageUrls.isEmpty
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      'assets/images/garage_cover.png',
                      width: double.infinity,
                      fit: BoxFit.contain,
                    ),
                  )
                : PhotoCarouselWidget(images: imageUrls),
          ),
          MileageInfo(
            mileageValue: car.mileage == null
                ? 'Не указан'
                : _formatMileage(car.mileage!),
            lastVisitDate:
                dateFormatter.format(car.lastInspectionDate) ?? 'Не указан',
          ),
          CarSpecsTable(specifications: specs),
          Text('История посещений СТО', style: textTheme.headlineSmall),
          const ServiceHistory(),
          if (car.description?.isNotEmpty == true)
            Text(car.description!, style: textTheme.bodyMedium),
          Row(
            spacing: 12,
            children: [
              Expanded(
                flex: 7,
                child: ActionButton(
                  onPressed: isBusy ? null : onEdit,
                  icon: Icons.edit,
                  text: 'Редактировать данные',
                ),
              ),
              Expanded(
                flex: 6,
                child: ActionButton(
                  onPressed: isBusy ? null : onDelete,
                  icon: Icons.delete,
                  text: 'Удалить автомобиль',
                ),
              ),
            ],
          ),
        ],
      ),
    ));
  }

  String _mediaUrl(String path) {
    final uri = Uri.tryParse(path);
    if (uri == null || uri.hasScheme) return path;
    return Uri.parse(ApiUrlsConstant.baseApiUrl).resolveUri(uri).toString();
  }

  String _formatMileage(int mileage) {
    final digits = mileage.toString();
    final formatted = StringBuffer();
    for (var index = 0; index < digits.length; index++) {
      if (index > 0 && (digits.length - index) % 3 == 0) {
        formatted.write(' ');
      }
      formatted.write(digits[index]);
    }
    return formatted.toString();
  }

  String _engineTypeLabel(String value) => switch (value.toUpperCase()) {
    'PETROL' => 'Бензин',
    'DIESEL' => 'Дизель',
    'GAS' => 'Газ',
    'HYBRID' => 'Гибрид',
    'ELECTRIC' => 'Электрический',
    _ => value,
  };

  String _driveLabel(String value) => switch (value.toUpperCase()) {
    'FWD' => 'Передний',
    'RWD' => 'Задний',
    'AWD' || '4WD' => 'Полный',
    _ => value,
  };

  String _transmissionLabel(String value) => switch (value.toUpperCase()) {
    'MECHANIC' => 'Механическая',
    'AUTOMATIC' => 'Автоматическая',
    'HALF_AUTOMATIC' => 'Полуавтоматическая',
    _ => value,
  };

  String _bodyTypeLabel(int value) => switch (value) {
    1 => 'Седан',
    2 => 'Купе',
    3 => 'Кроссовер',
    5 => 'Хэтчбек',
    6 => 'Лифтбек',
    7 => 'Пикап',
    8 => 'Минивэн',
    9 => 'Электрокар',
    10 => 'Универсал',
    11 => 'Внедорожник',
    16 => 'Лимузин',
    17 => 'Кабриолет',
    18 => 'Джип',
    _ => '$value',
  };
}

class _EditCarDialog extends StatefulWidget {
  const _EditCarDialog({required this.car});

  final GarageCar car;

  @override
  State<_EditCarDialog> createState() => _EditCarDialogState();
}

class _EditCarDialogState extends State<_EditCarDialog> {
  late final TextEditingController _brandController = TextEditingController(
    text: widget.car.brand,
  );
  late final TextEditingController _modelController = TextEditingController(
    text: widget.car.model,
  );
  late final TextEditingController _yearController = TextEditingController(
    text: widget.car.year?.toString() ?? '',
  );
  late final TextEditingController _vinController = TextEditingController(
    text: widget.car.vin ?? '',
  );

  @override
  void dispose() {
    _brandController.dispose();
    _modelController.dispose();
    _yearController.dispose();
    _vinController.dispose();
    super.dispose();
  }

  void _submit() {
    final parsedYear = int.tryParse(_yearController.text.trim());
    if (_brandController.text.trim().isEmpty ||
        _modelController.text.trim().isEmpty ||
        _vinController.text.trim().isEmpty ||
        parsedYear == null ||
        parsedYear < 1900 ||
        parsedYear > DateTime.now().year) {
      ScaffoldMessenger.of(context)
          .showSnackBar(AppSnackBar.warning('Заполните все поля корректно.'));
      return;
    }

    final car = widget.car;
    Navigator.pop(
      context,
      GarageCarUpdateInput(
        id: car.id,
        brand: _brandController.text.trim(),
        model: _modelController.text.trim(),
        year: parsedYear,
        vin: _vinController.text.trim(),
        mileage: car.mileage,
        drive: car.drive,
        engineType: car.engineType,
        engineVolume: car.engineVolume,
        enginePower: car.enginePower,
        engineName: car.engineName,
        bodyType: car.bodyType,
        registrationNumber: car.registrationNumber,
        transmission: car.transmission,
        color: car.color,
        description: car.description,
      ),
    );
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Редактировать автомобиль'),
    content: SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _brandController,
            decoration: const InputDecoration(labelText: 'Марка'),
          ),
          TextField(
            controller: _modelController,
            decoration: const InputDecoration(labelText: 'Модель'),
          ),
          TextField(
            controller: _yearController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Год выпуска'),
          ),
          TextField(
            controller: _vinController,
            decoration: const InputDecoration(labelText: 'VIN'),
          ),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        style: DialogActionButtonStyle.secondaryText,
        child: const Text('Отмена'),
      ),
      FilledButton(
        style: DialogActionButtonStyle.primaryFilled,
        onPressed: _submit,
        child: const Text('Сохранить'),
      ),
    ],
  );
}

class _DetailsError extends StatelessWidget {
  const _DetailsError({required this.message});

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
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back),
            label: const Text('Вернуться в гараж'),
          ),
        ],
      ),
    ),
  );
}
