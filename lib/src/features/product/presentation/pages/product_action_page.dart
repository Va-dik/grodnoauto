import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/form_placements/form_placement_service.dart';
import 'package:grodno_sto/src/core/presentation/widgets/app_snack_bar/app_snack_bar.dart';
import 'package:grodno_sto/src/core/presentation/widgets/fullscreen_image_viewer/fullscreen_image_viewer.dart';
import 'package:grodno_sto/src/features/auth/presentation/widgets/guest_access_page.dart';
import 'package:grodno_sto/src/features/orders/data/datasources/remote/orders_remote_datasource.dart';
import 'package:grodno_sto/src/features/orders/data/repositories/orders_repository_impl.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/create_modal_order_input.dart';
import 'package:grodno_sto/src/features/orders/presentation/bloc/orders_bloc.dart';
import 'package:grodno_sto/src/features/product/domain/entities/product_details.dart';
import 'package:grodno_sto/src/features/profile/data/datasources/remote/profile_remote_data_source.dart';
import 'package:grodno_sto/src/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:grodno_sto/src/features/profile/domain/entities/profile.dart';
import 'package:grodno_sto/src/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:grodno_sto/src/features/services/data/datasources/remote/services_remote_data_source.dart';
import 'package:grodno_sto/src/features/services/data/repositories/services_repository_impl.dart';
import 'package:grodno_sto/src/features/services/presentation/bloc/services_bloc.dart';
import 'package:grodno_sto/src/features/site_settings/presentation/widgets/site_settings_call_button.dart';

enum ProductActionType {
  testDrive(9, 'Тест-драйв', 'Оформить Тест-драйв'),
  consultation(11, 'Консультация по автомобилю', 'Консультация'),
  reservation(10, 'Резерв автомобиля', 'Зарезервировать');

  const ProductActionType(this.orderType, this.title, this.buttonLabel);

  final int orderType;
  final String title;
  final String buttonLabel;

  bool get isReservation => this == ProductActionType.reservation;

  /// Ключ размещения формы в админке сайта.
  String get placementKey => switch (this) {
    ProductActionType.testDrive => 'test_drive',
    ProductActionType.consultation => 'consultation',
    ProductActionType.reservation => 'reserve',
  };
}

class ProductActionPage extends StatelessWidget {
  const ProductActionPage({
    required this.product,
    required this.actionType,
    super.key,
  });

  final ProductDetails product;
  final ProductActionType actionType;

  @override
  Widget build(BuildContext context) {
    // Настройка формы из админки: Bitrix открывается и гостю,
    // выключенное размещение форму не показывает, native и
    // недоступная конфигурация — прежняя нативная форма.
    return FutureBuilder<FormPlacementConfig?>(
      future: FormPlacementService.instance.config(actionType.placementKey),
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
        title: 'Заявка на автомобиль',
        message:
            'Войдите, чтобы записаться на тест-драйв, консультацию или резерв.',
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
          create: (_) => ProfileBloc(
            profileRepository: ProfileRepositoryImpl(
              remoteDataSource: ProfileRemoteDataSourceImpl(
                apiClient: apiClient,
              ),
            ),
          )..add(const ProfileEvent.load()),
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
      ],
      child: _ProductActionForm(product: product, actionType: actionType),
    );
  }
}

class _ProductActionForm extends StatefulWidget {
  const _ProductActionForm({required this.product, required this.actionType});

  final ProductDetails product;
  final ProductActionType actionType;

  @override
  State<_ProductActionForm> createState() => _ProductActionFormState();
}

class _ProductActionFormState extends State<_ProductActionForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  Profile? _profile;
  bool _profileLoaded = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _setProfile(Profile profile) {
    if (_profileLoaded) return;
    _profileLoaded = true;
    _profile = profile;

    _nameController.text = [
      profile.firstName,
      profile.middleName,
      profile.lastName,
    ].where((part) => part?.trim().isNotEmpty == true).join(' ');

    final digits = profile.phone?.replaceAll(RegExp(r'\D'), '') ?? '';
    _phoneController.text = digits.startsWith('375')
        ? digits.substring(3)
        : digits;
  }

  void _submit() {
    final phone = widget.actionType.isReservation
        ? '+375${_phoneController.text.trim()}'
        : _profile?.phone;
    if (widget.actionType.isReservation && !_formKey.currentState!.validate()) {
      return;
    }

    context.read<OrdersBloc>().add(
      OrdersEvent.createModalOrder(
        CreateModalOrderInput(
          title: widget.actionType.title,
          typeId: widget.actionType.orderType,
          phone: phone,
          productId: widget.product.id,
          message: [
            'Автомобиль: ${widget.product.name}',
            if (widget.actionType.isReservation)
              'Контактное лицо: ${_nameController.text.trim()}'
            else if (_profile != null)
              'Контактное лицо: ${_profileName(_profile!)}',
            if (widget.actionType.isReservation) 'Резерв автомобиля',
          ].join('\n'),
        ),
      ),
    );
  }

  String _profileName(Profile profile) => [
    profile.firstName,
    profile.middleName,
    profile.lastName,
  ].where((part) => part?.trim().isNotEmpty == true).join(' ');

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileBloc, ProfileState>(
      listener: (context, state) {
        state.maybeWhen(
          ready: (profile, _, _, _) => _setProfile(profile),
          phoneCodeSent: (profile, _, _, _) => _setProfile(profile),
          phoneUpdated: (profile, _, _) => _setProfile(profile),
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
            appBar: AppBar(
              leading: IconButton(
                tooltip: 'Закрыть',
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
              ),
            ),
            body: SafeArea(
              top: false,
              child: widget.actionType.isReservation
                  ? _buildReservationForm(
                      error: error,
                      isSubmitting: isSubmitting,
                    )
                  : _buildInquiryPage(error: error, isSubmitting: isSubmitting),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInquiryPage({
    required String? error,
    required bool isSubmitting,
  }) => LayoutBuilder(
    builder: (context, constraints) => SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: constraints.maxHeight - 36),
        child: Column(
          children: [
            Text(
              '${widget.actionType.title} по автомобилю ${widget.product.name}',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 28),
            SizedBox(
              height: (constraints.maxHeight * 0.4).clamp(200.0, 360.0),
              child: _ProductActionImage(product: widget.product),
            ),
            if (error != null) ...[
              const SizedBox(height: 12),
              Text(
                error,
                style: const TextStyle(color: Colors.red),
                textAlign: TextAlign.center,
              ),
            ],
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton(
                onPressed: isSubmitting ? null : _submit,
                style: _primaryButtonStyle,
                child: isSubmitting
                    ? const _SubmittingIndicator()
                    : Text(
                        'Отправить заявку',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(color: Colors.white),
                      ),
              ),
            ),
            const SizedBox(height: 28),
            const Text('Или позвоните сейчас'),
            const SizedBox(height: 4),
            const SiteSettingsCallButton(kind: SitePhoneKind.consultation),
          ],
        ),
      ),
    ),
  );

  Widget _buildReservationForm({
    required String? error,
    required bool isSubmitting,
  }) => Form(
    key: _formKey,
    child: ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        Text(
          widget.actionType.title,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 32),
        const _FormLabel('Автомобиль'),
        const SizedBox(height: 8),
        _ReservationCarCard(product: widget.product),
        const SizedBox(height: 32),
        const _FormLabel('Контакты для связи'),
        const SizedBox(height: 14),
        TextFormField(
          controller: _nameController,
          textCapitalization: TextCapitalization.words,
          decoration: _reservationInputDecoration('Введите ФИО'),
          validator: (value) =>
              value == null || value.trim().isEmpty ? 'Введите ФИО' : null,
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(9),
          ],
          decoration: _reservationInputDecoration(
            'Номер телефона',
            prefix: const _BelarusPhonePrefix(),
          ),
          validator: (value) => value == null || value.trim().length != 9
              ? 'Введите номер телефона'
              : null,
        ),
        const SizedBox(height: 32),
        _ReservationAddress(),
        if (error != null) ...[
          const SizedBox(height: 16),
          Text(
            error,
            style: const TextStyle(color: Colors.red),
            textAlign: TextAlign.center,
          ),
        ],
        const SizedBox(height: 28),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: FilledButton(
            onPressed: isSubmitting ? null : _submit,
            style: _primaryButtonStyle,
            child: isSubmitting
                ? const _SubmittingIndicator()
                : Text(
                    'Отправить заявку',
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(color: Colors.white),
                  ),
          ),
        ),
      ],
    ),
  );
}

class _ProductActionImage extends StatelessWidget {
  const _ProductActionImage({required this.product});

  final ProductDetails product;

  @override
  Widget build(BuildContext context) {
    final image = product.images.isEmpty ? null : product.images.first;
    if (image == null) {
      return Image.asset(
        'assets/images/car_direction_left_4x.png',
        fit: BoxFit.contain,
      );
    }
    return FullscreenImageTap(
      imageProvider: NetworkImage(image),
      child: Image.network(
        image,
        fit: BoxFit.contain,
        errorBuilder: (_, _, _) => Image.asset(
          'assets/images/car_direction_left_4x.png',
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}

class _ReservationCarCard extends StatelessWidget {
  const _ReservationCarCard({required this.product});

  final ProductDetails product;

  @override
  Widget build(BuildContext context) {
    final image = product.images.isEmpty ? null : product.images.first;
    final summary = product.specifications
        .take(3)
        .map((specification) => specification.value)
        .join(', ');
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F4F4),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            height: 54,
            child: image == null
                ? Image.asset(
                    'assets/images/garage_cover.png',
                    fit: BoxFit.contain,
                  )
                : FullscreenImageTap(
                    imageProvider: NetworkImage(image),
                    child: Image.network(
                      image,
                      fit: BoxFit.contain,
                      errorBuilder: (_, _, _) => Image.asset(
                        'assets/images/garage_cover.png',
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
                  product.name,
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                if (summary.isNotEmpty)
                  Text(
                    summary,
                    style: const TextStyle(color: Color(0xFF989AAB)),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ReservationAddress extends StatelessWidget {
  @override
  Widget build(BuildContext context) =>
      BlocBuilder<ServicesBloc, ServicesState>(
        builder: (context, state) {
          final address = state.maybeWhen(
            ready: (services) {
              for (final service in services) {
                final parts = [
                  service.city,
                  service.address,
                ].where((part) => part?.trim().isNotEmpty == true).toList();
                if (parts.isNotEmpty) return parts.join(', ');
              }
              return null;
            },
            orElse: () => null,
          );
          return Column(
            children: [
              const Text('По адресу'),
              const SizedBox(height: 4),
              Text(
                address ?? 'Адрес уточняется',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.w700),
              ),
            ],
          );
        },
      );
}

class _FormLabel extends StatelessWidget {
  const _FormLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) =>
      Text(text, style: Theme.of(context).textTheme.titleMedium);
}

class _BelarusPhonePrefix extends StatelessWidget {
  const _BelarusPhonePrefix();

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.only(left: 4, right: 12),
    child: Text('+375'),
  );
}

class _SubmittingIndicator extends StatelessWidget {
  const _SubmittingIndicator();

  @override
  Widget build(BuildContext context) => const SizedBox(
    width: 22,
    height: 22,
    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
  );
}

final _primaryButtonStyle = FilledButton.styleFrom(
  backgroundColor: const Color(0xFF295EFF),
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
);

InputDecoration _reservationInputDecoration(
  String hintText, {
  Widget? prefix,
}) => InputDecoration(
  hintText: hintText,
  hintStyle: const TextStyle(color: Color(0xFF989AAB)),
  prefixIcon: prefix == null
      ? null
      : Padding(padding: const EdgeInsets.only(left: 12), child: prefix),
  prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
  border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: const BorderSide(color: Color(0xFF989AAB)),
  ),
  enabledBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: const BorderSide(color: Color(0xFF989AAB)),
  ),
);
