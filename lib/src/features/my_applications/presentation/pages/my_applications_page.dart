import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/core/presentation/widgets/app_snack_bar/app_snack_bar.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/data/services/form_placements/form_placement_service.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:grodno_sto/src/features/appeal_history/presentation/pages/appeal_history_page.dart';
import 'package:grodno_sto/src/features/auth/presentation/widgets/guest_access_page.dart';
import 'package:grodno_sto/src/features/my_applications/presentation/widgets/active_ticket_card.dart';
import 'package:grodno_sto/src/features/my_applications/presentation/widgets/history_ticket_section.dart';
import 'package:grodno_sto/src/features/orders/data/datasources/remote/orders_remote_datasource.dart';
import 'package:grodno_sto/src/features/orders/data/repositories/orders_repository_impl.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/create_modal_order_input.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/create_order_input.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/order.dart';
import 'package:grodno_sto/src/features/orders/presentation/bloc/orders_bloc.dart';
import 'package:grodno_sto/src/features/site_settings/presentation/widgets/site_settings_call_button.dart';

class MyApplicationPage extends StatelessWidget {
  const MyApplicationPage({super.key});

  @override
  Widget build(BuildContext context) {
    if (!isAuthenticated(context)) {
      return const GuestAccessPage(
        title: 'Мои заявки',
        message: 'Войдите, чтобы просматривать и создавать заявки.',
      );
    }

    return BlocProvider(
      create: (_) => OrdersBloc(
        ordersRepository: OrdersRepositoryImpl(
          remoteDataSource: OrdersRemoteDataSourceImpl(apiClient: ApiClient()),
        ),
      )..add(const OrdersEvent.loadOrders()),
      child: const MyApplicationsView(),
    );
  }
}

/// Чат одной заявки по id — точка входа для тапа по push
/// (type=ticket): свой OrdersBloc, заявка перечитывается с API.
class TicketChatPage extends StatelessWidget {
  const TicketChatPage({required this.ticketId, super.key});

  final int ticketId;

  @override
  Widget build(BuildContext context) {
    if (!isAuthenticated(context)) {
      return const GuestAccessPage(
        title: 'Мои заявки',
        message: 'Войдите, чтобы просматривать и создавать заявки.',
      );
    }
    return BlocProvider(
      create: (_) => OrdersBloc(
        ordersRepository: OrdersRepositoryImpl(
          remoteDataSource: OrdersRemoteDataSourceImpl(apiClient: ApiClient()),
        ),
      )..add(OrdersEvent.loadOrder(ticketId)),
      // Без appBar: у AppealHistoryPage свой, внешний нужен только
      // состояниям загрузки/ошибки.
      child: Scaffold(body: _ApplicationDetailsPage(orderId: ticketId)),
    );
  }
}

class MyApplicationsTab extends StatelessWidget {
  const MyApplicationsTab({super.key});

  @override
  Widget build(BuildContext context) =>
      const _MyApplicationsScaffold(appBar: null);
}

class MyApplicationsView extends StatelessWidget {
  const MyApplicationsView({super.key});

  @override
  Widget build(BuildContext context) =>
      const _MyApplicationsScaffold(appBar: CustomAppBar(title: null));
}

class _MyApplicationsScaffold extends StatelessWidget {
  const _MyApplicationsScaffold({required this.appBar});

  final PreferredSizeWidget? appBar;

  @override
  Widget build(BuildContext context) {
    if (!isAuthenticated(context)) {
      return const GuestAccessPage(
        title: 'Мои заявки',
        message: 'Войдите, чтобы просматривать и создавать заявки.',
      );
    }

    return Scaffold(
      appBar: appBar,
      body: BlocListener<OrdersBloc, OrdersState>(
        listenWhen: (previous, current) =>
            current.maybeWhen(created: (_) => true, orElse: () => false),
        listener: (context, state) {
          context.read<OrdersBloc>().add(const OrdersEvent.loadOrders());
        },
        child: BlocBuilder<OrdersBloc, OrdersState>(
          builder: (context, state) => state.when(
            initial: () => const Center(child: CircularProgressIndicator()),
            loading: () => const Center(child: CircularProgressIndicator()),
            ready: (orders) => _ApplicationsList(orders: orders),
            orderReady: (_) => const Center(child: CircularProgressIndicator()),
            submitting: () => const Center(child: CircularProgressIndicator()),
            created: (_) => const Center(child: CircularProgressIndicator()),
            commentAdded: (_) =>
                const Center(child: CircularProgressIndicator()),
            error: (message) => _ApplicationsError(
              message: message,
              onRetry: () => context.read<OrdersBloc>().add(
                const OrdersEvent.loadOrders(),
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: FormPlacementVisibility(
        placementKey: 'new_ticket',
        child: FloatingActionButton(
          backgroundColor: Color.fromARGB(255, 0, 0, 0),
          foregroundColor: const Color.fromRGBO(255, 255, 255, 1),
          tooltip: 'Создать заявку',
          onPressed: () => _openCreate(context),
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  /// Размещение «Новая заявка (ЛК)» из админки: Bitrix-форма
  /// открывается во встроенном браузере, native — прежние варианты
  /// создания заявки в приложении.
  Future<void> _openCreate(BuildContext context) async {
    final config = await FormPlacementService.instance.config('new_ticket');
    if (!context.mounted) return;
    if (config != null && !config.isActive) return;
    if (config != null && config.opensBitrix) {
      await openFormPlacement(
        context,
        key: 'new_ticket',
        nativeBuilder: (_) => const SizedBox.shrink(),
      );
      return;
    }
    await _showCreateOptions(context);
  }

  Future<void> _showCreateOptions(BuildContext context) async {
    final method = await showModalBottomSheet<_CreateMethod>(
      context: context,
      constraints: AdaptiveLayout.sheetConstraints,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.assignment_outlined),
              title: const Text('Создать заявку'),
              subtitle: const Text('Полная форма заявки'),
              onTap: () => Navigator.pop(sheetContext, _CreateMethod.full),
            ),
            ListTile(
              leading: const Icon(Icons.flash_on_outlined),
              title: const Text('Быстрая заявка'),
              subtitle: const Text('Краткая форма заявки'),
              onTap: () => Navigator.pop(sheetContext, _CreateMethod.modal),
            ),
          ],
        ),
      ),
    );
    if (method == null || !context.mounted) return;
    final bloc = context.read<OrdersBloc>();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      constraints: AdaptiveLayout.sheetConstraints,
      builder: (_) => BlocProvider.value(
        value: bloc,
        child: _CreateApplicationSheet(isModal: method == _CreateMethod.modal),
      ),
    );
  }
}

enum _CreateMethod { full, modal }

class _ApplicationsList extends StatelessWidget {
  const _ApplicationsList({required this.orders});

  final List<Order> orders;

  @override
  Widget build(BuildContext context) {
    bool isClosed(Order order) =>
        order.status == 'CLOSED' || order.status == 'Закрыт';
    final activeOrders = orders.where((order) => !isClosed(order)).toList();
    final historyOrders = orders.where(isClosed).toList();

    return RefreshIndicator(
      onRefresh: () async {
        final bloc = context.read<OrdersBloc>();
        final loaded = bloc.stream.firstWhere(
          (state) => state.maybeWhen(
            ready: (_) => true,
            error: (_) => true,
            orElse: () => false,
          ),
        );
        bloc.add(const OrdersEvent.loadOrders());
        await loaded;
      },
      child: AdaptiveContent(
        child: Padding(
        padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Мои заявки',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: 16),
              if (activeOrders.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Text('Активных заявок пока нет.'),
                )
              else
                ...activeOrders.map(
                  (order) => ActiveTicketCard(
                    order: order,
                    withDetailsButton: true,
                    onDetailsPressed: () => _openOrder(context, order.id),
                  ),
                ),
              const SizedBox(height: 16),
              if (historyOrders.isEmpty && activeOrders.isEmpty)
                const Padding(
                  padding: EdgeInsets.only(bottom: 20),
                  child: Text('История заявок пока пуста.'),
                ),
              if (historyOrders.isNotEmpty)
                TicketHistorySection(
                  historyTickets: historyOrders,
                  onTicketTap: (order) => _openOrder(context, order.id),
                ),
            ],
          ),
        ),
      )),
    );
  }

  Future<void> _openOrder(BuildContext context, int orderId) async {
    final bloc = context.read<OrdersBloc>();
    bloc.add(OrdersEvent.loadOrder(orderId));
    await Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => BlocProvider.value(
          value: bloc,
          child: _ApplicationDetailsPage(orderId: orderId),
        ),
      ),
    );
  }
}

class _ApplicationsError extends StatelessWidget {
  const _ApplicationsError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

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
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: const Text('Повторить'),
          ),
        ],
      ),
    ),
  );
}

class _ApplicationDetailsPage extends StatelessWidget {
  const _ApplicationDetailsPage({required this.orderId});

  final int orderId;

  @override
  Widget build(BuildContext context) {
    final ordersBloc = context.read<OrdersBloc>();
    return PopScope<void>(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          ordersBloc.add(const OrdersEvent.loadOrders());
        }
      },
      child: BlocBuilder<OrdersBloc, OrdersState>(
        buildWhen: (previous, current) => current.maybeWhen(
          orderReady: (_) => true,
          error: (_) => true,
          orElse: () => false,
        ),
        builder: (context, state) => state.when(
          initial: () => const Center(child: CircularProgressIndicator()),
          loading: () => const Center(child: CircularProgressIndicator()),
          ready: (_) => const Center(child: CircularProgressIndicator()),
          orderReady: (order) => AppealHistoryPage(order: order),
          submitting: () => const Center(child: CircularProgressIndicator()),
          created: (_) => const Center(child: CircularProgressIndicator()),
          commentAdded: (_) => const Center(child: CircularProgressIndicator()),
          error: (message) => Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(message, textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () => context.read<OrdersBloc>().add(
                      OrdersEvent.loadOrder(orderId),
                    ),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Повторить'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

enum _ApplicationType {
  carPurchase(1, 'Покупка автомобиля'),
  carRepair(2, 'Ремонт автомобиля'),
  bodyRepair(3, 'Ремонт кузова'),
  inspection(4, 'Техосмотр'),
  callback(5, 'Обратный звонок'),
  serviceAppointment(6, 'Запись на СТО'),
  consultation(7, 'Консультация'),
  callRequest(8, 'Заявка на звонок'),
  testDrive(9, 'Тест-драйв'),
  carReservation(10, 'Резерв автомобиля'),
  carConsultation(11, 'Консультация по автомобилю'),
  carSelection(12, 'Подбор автомобиля');

  const _ApplicationType(this.id, this.label);

  final int id;
  final String label;
}

class _CreateApplicationSheet extends StatefulWidget {
  const _CreateApplicationSheet({required this.isModal});

  final bool isModal;

  @override
  State<_CreateApplicationSheet> createState() =>
      _CreateApplicationSheetState();
}

class _CreateApplicationSheetState extends State<_CreateApplicationSheet> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _phoneController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _productIdController = TextEditingController();
  _ApplicationType _type = _ApplicationType.serviceAppointment;

  @override
  void dispose() {
    _titleController.dispose();
    _phoneController.dispose();
    _descriptionController.dispose();
    _productIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrdersBloc, OrdersState>(
      listenWhen: (previous, current) =>
          current.maybeWhen(created: (_) => true, orElse: () => false),
      listener: (context, state) {
        final messenger = ScaffoldMessenger.of(context);
        Navigator.pop(context);
        messenger.showSnackBar(AppSnackBar.success('Заявка успешно создана.'));
      },
      builder: (context, state) {
        final isSubmitting = state.maybeWhen(
          submitting: () => true,
          orElse: () => false,
        );
        final error = state.maybeWhen(
          error: (message) => message,
          orElse: () => null,
        );
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              top: 20,
              bottom: MediaQuery.viewInsetsOf(context).bottom + 20,
            ),
            child: Form(
              key: _formKey,
              child: ListView(
                shrinkWrap: true,
                children: [
                  Text(
                    widget.isModal ? 'Быстрая заявка' : 'Создать заявку',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<_ApplicationType>(
                    initialValue: _type,
                    decoration: const InputDecoration(labelText: 'Тип заявки'),
                    items: _ApplicationType.values
                        .map(
                          (type) => DropdownMenuItem(
                            value: type,
                            child: Text(type.label),
                          ),
                        )
                        .toList(),
                    onChanged: (type) {
                      if (type != null) setState(() => _type = type);
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _titleController,
                    decoration: InputDecoration(
                      labelText: widget.isModal
                          ? 'Тема заявки'
                          : 'Имя или тема заявки',
                    ),
                    maxLength: widget.isModal ? 255 : null,
                    validator: widget.isModal
                        ? (value) => value == null || value.trim().isEmpty
                              ? 'Укажите тему заявки'
                              : null
                        : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _phoneController,
                    decoration: const InputDecoration(labelText: 'Телефон'),
                    keyboardType: TextInputType.phone,
                  ),
                  const SiteSettingsCallButton(
                    kind: SitePhoneKind.consultation,
                    labelPrefix: 'Позвонить нам:',
                  ),
                  const SizedBox(height: 12),
                  if (widget.isModal) ...[
                    TextFormField(
                      controller: _productIdController,
                      decoration: const InputDecoration(
                        labelText: 'ID товара (необязательно)',
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) return null;
                        if (int.tryParse(value.trim()) == null) {
                          return 'Введите числовой ID товара';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                  ],
                  TextFormField(
                    controller: _descriptionController,
                    decoration: InputDecoration(
                      labelText: widget.isModal ? 'Сообщение' : 'Описание',
                    ),
                    minLines: 3,
                    maxLines: 5,
                  ),
                  if (error != null) ...[
                    const SizedBox(height: 12),
                    Text(error, style: const TextStyle(color: Colors.red)),
                  ],
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: isSubmitting ? null : _submit,
                    child: isSubmitting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Отправить'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final phone = _optionalValue(_phoneController.text);
    final description = _optionalValue(_descriptionController.text);
    if (widget.isModal) {
      final title = _titleController.text.trim();
      context.read<OrdersBloc>().add(
        OrdersEvent.createModalOrder(
          CreateModalOrderInput(
            title: title,
            typeId: _type.id,
            phone: phone,
            productId: int.tryParse(_productIdController.text.trim()),
            message: description,
          ),
        ),
      );
    } else {
      context.read<OrdersBloc>().add(
        OrdersEvent.createOrder(
          CreateOrderInput(
            type: _type.id,
            name: _optionalValue(_titleController.text),
            phone: phone,
            description: description,
          ),
        ),
      );
    }
  }

  String? _optionalValue(String value) {
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}
