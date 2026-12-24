import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/components/constants/api_urls/api_urls_constant.dart';
import 'package:grodno_sto/src/core/data/models/service_center/service_center_model.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/form_placements/form_placement_service.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/core/presentation/widgets/app_snack_bar/app_snack_bar.dart';
import 'package:grodno_sto/src/core/presentation/widgets/fullscreen_image_viewer/fullscreen_image_viewer.dart';
import 'package:grodno_sto/src/features/auth/presentation/widgets/guest_access_page.dart';
import 'package:grodno_sto/src/features/garage/domain/entities/garage_car.dart';
import 'package:grodno_sto/src/features/orders/data/datasources/remote/orders_remote_datasource.dart';
import 'package:grodno_sto/src/features/orders/data/repositories/orders_repository_impl.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/create_order_input.dart';
import 'package:grodno_sto/src/features/orders/presentation/bloc/orders_bloc.dart';
import 'package:grodno_sto/src/features/profile/data/datasources/remote/profile_remote_data_source.dart';
import 'package:grodno_sto/src/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:grodno_sto/src/features/profile/domain/entities/profile.dart';
import 'package:grodno_sto/src/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:grodno_sto/src/features/services/data/datasources/remote/services_remote_data_source.dart';
import 'package:grodno_sto/src/features/services/data/repositories/services_repository_impl.dart';
import 'package:grodno_sto/src/features/services/presentation/bloc/services_bloc.dart';
import 'package:grodno_sto/src/features/site_settings/presentation/widgets/site_settings_call_button.dart';

class ServiceAppointmentPage extends StatelessWidget {
  const ServiceAppointmentPage({
    super.key,
    this.selectedCar,
    this.ticketTypeId,
    this.placementKey,
  });

  final GarageCar? selectedCar;

  /// Тип нативной заявки из блока конструктора (`ticket_type_id`).
  /// Если блок тип не задал, сохраняется прежнее поведение экрана:
  /// запись на СТО (тип 6 в API).
  final int? ticketTypeId;

  /// Ключ размещения формы в админке сайта (`service_booking` для
  /// записи на СТО). Null — обычная нативная форма без настройки
  /// размещения (например, форма из блока конструктора).
  final String? placementKey;

  @override
  Widget build(BuildContext context) {
    final key = placementKey;
    if (key == null) return _buildNative(context);
    // Bitrix-форма размещения открывается и гостю; выключенное
    // размещение форму не показывает; native/нет конфигурации —
    // прежняя нативная запись.
    return FutureBuilder<FormPlacementConfig?>(
      future: FormPlacementService.instance.config(key),
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final config = snapshot.data;
        if (config != null && !config.isActive) {
          return const Scaffold(
            body: Center(child: Text('Форма временно недоступна.')),
          );
        }
        if (config != null && config.opensBitrix) {
          return BitrixFormPage(formUrl: config.formUrl!.trim());
        }
        return _buildNative(context);
      },
    );
  }

  Widget _buildNative(BuildContext context) {
    if (!isAuthenticated(context)) {
      return const GuestAccessPage(
        title: 'Запись на СТО',
        message: 'Войдите, чтобы записаться на обслуживание.',
      );
    }

    final apiClient = ApiClient();
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => OrdersBloc(
            ordersRepository: OrdersRepositoryImpl(
              remoteDataSource: OrdersRemoteDataSourceImpl(
                apiClient: apiClient,
              ),
            ),
          ),
        ),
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
          create: (_) => ProfileBloc(
            profileRepository: ProfileRepositoryImpl(
              remoteDataSource: ProfileRemoteDataSourceImpl(
                apiClient: apiClient,
              ),
            ),
          )..add(const ProfileEvent.load()),
        ),
      ],
      child: _ServiceAppointmentForm(
        selectedCar: selectedCar,
        ticketTypeId: ticketTypeId,
      ),
    );
  }
}

class _ServiceAppointmentForm extends StatefulWidget {
  const _ServiceAppointmentForm({
    required this.selectedCar,
    required this.ticketTypeId,
  });

  final GarageCar? selectedCar;
  final int? ticketTypeId;

  @override
  State<_ServiceAppointmentForm> createState() =>
      _ServiceAppointmentFormState();
}

class _ServiceAppointmentFormState extends State<_ServiceAppointmentForm> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _reasonController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  int? _selectedShopId;
  bool _profileApplied = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _reasonController.dispose();
    super.dispose();
  }

  void _applyProfile(Profile profile) {
    if (_profileApplied) return;
    _profileApplied = true;

    _nameController.text = [
      profile.firstName,
      profile.middleName,
      profile.lastName,
    ].where((part) => part?.trim().isNotEmpty == true).join(' ');

    final phone = profile.phone?.trim();
    if (phone == null || phone.isEmpty) return;
    final digits = phone.replaceAll(RegExp(r'\D'), '');
    _phoneController.text = digits.startsWith('375')
        ? digits.substring(3)
        : digits;
  }

  void _submit(ServiceCenterModel? shop) {
    if (!_formKey.currentState!.validate() || shop == null) return;

    context.read<OrdersBloc>().add(
      OrdersEvent.createOrder(
        CreateOrderInput(
          type: (widget.ticketTypeId != null && widget.ticketTypeId! > 0)
              ? widget.ticketTypeId!
              : 6,
          shopId: shop.id,
          carId: widget.selectedCar?.id,
          name: _nameController.text.trim(),
          phone: '+375${_phoneController.text.trim()}',
          description: _reasonController.text.trim(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileBloc, ProfileState>(
      listener: (context, state) {
        state.maybeWhen(
          ready: (profile, _, _, _) => _applyProfile(profile),
          phoneCodeSent: (profile, _, _, _) => _applyProfile(profile),
          phoneUpdated: (profile, _, _) => _applyProfile(profile),
          orElse: () {},
        );
      },
      child: BlocConsumer<OrdersBloc, OrdersState>(
        listenWhen: (previous, current) =>
            current.maybeWhen(created: (_) => true, orElse: () => false),
        listener: (context, state) {
          ScaffoldMessenger.of(context)
              .showSnackBar(AppSnackBar.success('Заявка успешно отправлена.'));
          Navigator.pop(context);
        },
        builder: (context, orderState) =>
            BlocBuilder<ServicesBloc, ServicesState>(
              builder: (context, servicesState) {
                final services = servicesState.maybeWhen(
                  ready: (items) => items,
                  orElse: () => const <ServiceCenterModel>[],
                );
                final selectedShop = _findSelectedShop(services);
                final isSubmitting = orderState.maybeWhen(
                  submitting: () => true,
                  orElse: () => false,
                );
                final error = orderState.maybeWhen(
                  error: (message) => message,
                  orElse: () => null,
                );

                return Scaffold(
                  body: SafeArea(
                    child: Column(
                      children: [
                        Align(
                          alignment: Alignment.centerRight,
                          child: IconButton(
                            tooltip: 'Закрыть',
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(
                              Icons.close,
                              color: Color(0xFF989AAB),
                              size: 28,
                            ),
                          ),
                        ),
                        Expanded(
                          child: AdaptiveContent(
                            maxWidth: AdaptiveLayout.formMaxWidth,
                            child: SingleChildScrollView(
                            padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                            child: Form(
                              key: _formKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Text(
                                    'Записаться на СТО',
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineMedium
                                        ?.copyWith(fontWeight: FontWeight.w700),
                                  ),
                                  const SizedBox(height: 32),
                                  const _FieldLabel('Автомобиль'),
                                  const SizedBox(height: 8),
                                  _AppointmentCarCard(car: widget.selectedCar),
                                  const SizedBox(height: 32),
                                  const _FieldLabel('Контакты для связи'),
                                  const SizedBox(height: 16),
                                  TextFormField(
                                    controller: _nameController,
                                    textCapitalization:
                                        TextCapitalization.words,
                                    decoration: _inputDecoration(
                                      hintText: 'Введите ФИО',
                                    ),
                                    validator: (value) =>
                                        value == null || value.trim().isEmpty
                                        ? 'Введите ФИО'
                                        : null,
                                  ),
                                  const SizedBox(height: 16),
                                  TextFormField(
                                    controller: _phoneController,
                                    keyboardType: TextInputType.phone,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                      LengthLimitingTextInputFormatter(9),
                                    ],
                                    decoration: _inputDecoration(
                                      hintText: 'Номер телефона',
                                      prefix: const _CountryCodePrefix(),
                                    ),
                                    validator: (value) =>
                                        value == null || value.trim().length < 7
                                        ? 'Введите номер телефона'
                                        : null,
                                  ),
                                  const SiteSettingsCallButton(
                                    kind: SitePhoneKind.consultation,
                                    labelPrefix: 'Позвонить нам:',
                                  ),
                                  const SizedBox(height: 8),
                                  _ShopSelector(
                                    state: servicesState,
                                    services: services,
                                    selectedShop: selectedShop,
                                    onChanged: (shop) => setState(
                                      () => _selectedShopId = shop?.id,
                                    ),
                                  ),
                                  const SizedBox(height: 32),
                                  const _FieldLabel('Причина обращения'),
                                  const SizedBox(height: 8),
                                  TextFormField(
                                    controller: _reasonController,
                                    maxLines: 2,
                                    textCapitalization:
                                        TextCapitalization.sentences,
                                    decoration: _inputDecoration(
                                      hintText: 'Например, плановая проверка или поломка',
                                      fillColor: const Color(0xFFF4F4F4),
                                      borderColor: Colors.transparent,
                                    ),
                                    validator: (value) =>
                                        value == null || value.trim().isEmpty
                                        ? 'Укажите причину обращения'
                                        : null,
                                  ),
                                  const SizedBox(height: 32),
                                  if (selectedShop != null)
                                    _AppointmentAddress(shop: selectedShop),
                                  if (error != null) ...[
                                    const SizedBox(height: 16),
                                    Text(
                                      error,
                                      style: const TextStyle(color: Colors.red),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          )),
                        ),
                        AdaptiveContent(
                          maxWidth: AdaptiveLayout.formMaxWidth,
                          child: Padding(
                          padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
                          child: SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: FilledButton(
                              onPressed: isSubmitting || selectedShop == null
                                  ? null
                                  : () => _submit(selectedShop),
                              style: FilledButton.styleFrom(
                                backgroundColor: Colors.black,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: isSubmitting
                                  ? const SizedBox(
                                      width: 22,
                                      height: 22,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : const Text(
                                      'Записаться',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                            ),
                          ),
                        )),
                      ],
                    ),
                  ),
                );
              },
            ),
      ),
    );
  }

  ServiceCenterModel? _findSelectedShop(List<ServiceCenterModel> services) {
    if (services.isEmpty) return null;
    for (final service in services) {
      if (service.id == _selectedShopId) return service;
    }
    return services.first;
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: Theme.of(context).textTheme.titleMedium
        ?.copyWith(fontWeight: FontWeight.w400),
  );
}

class _AppointmentCarCard extends StatelessWidget {
  const _AppointmentCarCard({required this.car});

  final GarageCar? car;

  @override
  Widget build(BuildContext context) {
    final imageUrl = car == null || car!.media.isEmpty
        ? null
        : _mediaUrl(car!.media.first);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F4F4),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 92,
            height: 50,
            child: imageUrl == null
                ? Image.asset('assets/images/haval.png', fit: BoxFit.contain)
                : FullscreenImageTap(
                    imageProvider: NetworkImage(imageUrl),
                    child: Image.network(
                      imageUrl,
                      fit: BoxFit.contain,
                      errorBuilder: (_, _, _) => Image.asset(
                        'assets/images/haval.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  car?.displayName.isNotEmpty == true
                      ? car!.displayName
                      : 'Автомобиль не выбран',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                if (car?.vin?.trim().isNotEmpty == true)
                  Text(
                    'VIN: ${car!.vin}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _mediaUrl(String path) {
    final uri = Uri.tryParse(path);
    if (uri == null || uri.hasScheme) return path;
    // Относительные пути медиа (uploads/...) живут от корня сайта,
    // а не от /api/ — резолв от baseApiUrl давал /api/uploads/... (404).
    return Uri.parse(ApiUrlsConstant.baseApiUrl)
        .replace(path: '/', query: null, fragment: null)
        .resolveUri(uri)
        .toString();
  }
}

class _CountryCodePrefix extends StatelessWidget {
  const _CountryCodePrefix();

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.only(left: 4, right: 12),
    child: Text('+375', style: TextStyle(color: Colors.black)),
  );
}

class _ShopSelector extends StatelessWidget {
  const _ShopSelector({
    required this.state,
    required this.services,
    required this.selectedShop,
    required this.onChanged,
  });

  final ServicesState state;
  final List<ServiceCenterModel> services;
  final ServiceCenterModel? selectedShop;
  final ValueChanged<ServiceCenterModel?> onChanged;

  @override
  Widget build(BuildContext context) {
    final isLoading = state.maybeWhen(
      initial: () => true,
      loading: () => true,
      orElse: () => false,
    );
    final error = state.maybeWhen(
      error: (message) => message,
      orElse: () => null,
    );

    if (isLoading) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 12),
        child: LinearProgressIndicator(),
      );
    }
    if (error != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(error, style: const TextStyle(color: Colors.red)),
          TextButton(
            onPressed: () =>
                context.read<ServicesBloc>().add(const ServicesEvent.load()),
            child: const Text('Повторить'),
          ),
        ],
      );
    }
    if (services.isEmpty) {
      return const Text(
        'Нет доступных сервисных центров.',
        style: TextStyle(color: Colors.red),
      );
    }

    return DropdownButtonFormField<ServiceCenterModel>(
      initialValue: selectedShop,
      decoration: _inputDecoration(
        hintText: 'Выберите, куда хотите обратиться',
      ),
      icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
      isExpanded: true,
      items: services
          .map(
            (shop) => DropdownMenuItem(
              value: shop,
              child: Text(shop.name, overflow: TextOverflow.ellipsis),
            ),
          )
          .toList(),
      onChanged: services.isEmpty ? null : onChanged,
      validator: (_) => selectedShop == null ? 'Выберите сервис' : null,
    );
  }
}

class _AppointmentAddress extends StatelessWidget {
  const _AppointmentAddress({required this.shop});

  final ServiceCenterModel shop;

  @override
  Widget build(BuildContext context) {
    final address = [
      shop.city,
      shop.address,
    ].where((part) => part?.trim().isNotEmpty == true).join(', ');
    return Column(
      children: [
        const Text('По адресу', textAlign: TextAlign.center),
        const SizedBox(height: 2),
        Text(
          address.isEmpty ? shop.name : address,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleLarge
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}

InputDecoration _inputDecoration({
  required String hintText,
  Widget? prefix,
  Color fillColor = Colors.white,
  Color borderColor = const Color(0xFF989AAB),
}) => InputDecoration(
  hintText: hintText,
  hintStyle: const TextStyle(color: Color(0xFF989AAB)),
  prefixIcon: prefix == null
      ? null
      : Padding(padding: const EdgeInsets.only(left: 12), child: prefix),
  prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
  filled: true,
  fillColor: fillColor,
  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
  border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: BorderSide(color: borderColor),
  ),
  enabledBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: BorderSide(color: borderColor),
  ),
  focusedBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: const BorderSide(color: Color(0xFF295EFF), width: 1.5),
  ),
  errorBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: const BorderSide(color: Colors.red),
  ),
);
