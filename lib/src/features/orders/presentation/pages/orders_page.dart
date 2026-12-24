import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/core/presentation/widgets/app_snack_bar/app_snack_bar.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/features/orders/data/datasources/remote/orders_remote_datasource.dart';
import 'package:grodno_sto/src/features/orders/data/repositories/orders_repository_impl.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/create_order_input.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/order.dart';
import 'package:grodno_sto/src/features/orders/presentation/bloc/orders_bloc.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OrdersBloc(
        ordersRepository: OrdersRepositoryImpl(
          remoteDataSource: OrdersRemoteDataSourceImpl(apiClient: ApiClient()),
        ),
      )..add(const OrdersEvent.loadOrders()),
      child: const _OrdersView(),
    );
  }
}

class _OrdersView extends StatelessWidget {
  const _OrdersView();

  @override
  Widget build(BuildContext context) {
    return BlocListener<OrdersBloc, OrdersState>(
      listenWhen: (previous, current) =>
          current.maybeWhen(created: (_) => true, orElse: () => false),
      listener: (context, state) {
        context.read<OrdersBloc>().add(const OrdersEvent.loadOrders());
      },
      child: BlocBuilder<OrdersBloc, OrdersState>(
        builder: (context, state) => state.when(
          initial: () => const Center(child: CircularProgressIndicator()),
          loading: () => const Center(child: CircularProgressIndicator()),
          submitting: () => const Center(child: CircularProgressIndicator()),
          created: (_) => const Center(child: CircularProgressIndicator()),
          commentAdded: (_) => const Center(child: CircularProgressIndicator()),
          error: (message) => _OrdersError(
            message: message,
            onRetry: () =>
                context.read<OrdersBloc>().add(const OrdersEvent.loadOrders()),
          ),
          orderReady: (_) => const SizedBox.shrink(),
          ready: (orders) => _OrdersList(orders: orders),
        ),
      ),
    );
  }
}

class _OrdersList extends StatelessWidget {
  const _OrdersList({required this.orders});

  final List<Order> orders;

  @override
  Widget build(BuildContext context) {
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
      child: orders.isEmpty
          ? ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(24),
              children: [
                const SizedBox(height: 90),
                const Icon(Icons.receipt_long_outlined, size: 56),
                const SizedBox(height: 12),
                Text(
                  'У вас пока нет заявок.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 20),
                Center(child: _CreateOrderButton()),
              ],
            )
          : AdaptiveContent(
              child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: _CreateOrderButton(),
                ),
                const SizedBox(height: 8),
                ...orders.map(
                  (order) => Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      title: Text(
                        order.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(
                          '№ ${order.number ?? order.id} · ${_statusLabel(order.status)}',
                        ),
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => _openOrder(context, order.id),
                    ),
                  ),
                ),
              ],
            )),
    );
  }

  Future<void> _openOrder(BuildContext context, int orderId) async {
    final bloc = context.read<OrdersBloc>();
    bloc.add(OrdersEvent.loadOrder(orderId));
    await Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) =>
            BlocProvider.value(value: bloc, child: const _OrderDetailsPage()),
      ),
    );
  }
}

class _CreateOrderButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) => FilledButton.icon(
    onPressed: () {
      final bloc = context.read<OrdersBloc>();
      Navigator.push<void>(
        context,
        MaterialPageRoute<void>(
          builder: (_) =>
              BlocProvider.value(value: bloc, child: const _CreateOrderPage()),
        ),
      );
    },
    icon: const Icon(Icons.add),
    label: const Text('Создать заявку'),
  );
}

class _OrderDetailsPage extends StatelessWidget {
  const _OrderDetailsPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Заказ')),
      body: PopScope<void>(
        onPopInvokedWithResult: (didPop, result) {
          if (didPop) {
            context.read<OrdersBloc>().add(const OrdersEvent.loadOrders());
          }
        },
        child: BlocBuilder<OrdersBloc, OrdersState>(
          builder: (context, state) => state.when(
            initial: () => const Center(child: CircularProgressIndicator()),
            loading: () => const Center(child: CircularProgressIndicator()),
            ready: (_) => const SizedBox.shrink(),
            submitting: () => const Center(child: CircularProgressIndicator()),
            created: (_) => const SizedBox.shrink(),
            commentAdded: (_) =>
                const Center(child: CircularProgressIndicator()),
            error: (message) => _OrdersError(
              message: message,
              onRetry: () => Navigator.pop(context),
            ),
            orderReady: (order) => _OrderDetails(order: order),
          ),
        ),
      ),
    );
  }
}

class _OrderDetails extends StatelessWidget {
  const _OrderDetails({required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final carName = [
      order.car?.brand,
      order.car?.model,
    ].where((value) => value?.isNotEmpty == true).join(' ');

    return AdaptiveContent(
      child: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(order.name, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        Text('№ ${order.number ?? order.id} · ${_statusLabel(order.status)}'),
        if (order.createdAt != null) ...[
          const SizedBox(height: 4),
          Text('Создано: ${_formatDate(order.createdAt!)}'),
        ],
        if (order.phone?.isNotEmpty == true) ...[
          const SizedBox(height: 16),
          Text('Телефон: ${order.phone}'),
        ],
        if (carName.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text('Автомобиль: $carName'),
          if (order.car?.year != null) Text('Год: ${order.car!.year}'),
          if (order.car?.vin?.isNotEmpty == true)
            Text('VIN: ${order.car!.vin}'),
        ],
        if (order.description?.isNotEmpty == true) ...[
          const SizedBox(height: 20),
          Text('Описание', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(order.description!),
        ],
        if (order.comments.isNotEmpty) ...[
          const SizedBox(height: 24),
          Text('Комментарии', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          ...order.comments.map(
            (comment) => Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (comment.title?.isNotEmpty == true)
                      Text(
                        comment.title!,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    Text(comment.message),
                    if (comment.createdAt != null)
                      Text(_formatDate(comment.createdAt!)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ],
    ));
  }
}

class _CreateOrderPage extends StatefulWidget {
  const _CreateOrderPage();

  @override
  State<_CreateOrderPage> createState() => _CreateOrderPageState();
}

class _CreateOrderPageState extends State<_CreateOrderPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _descriptionController = TextEditingController();
  int _type = 6;

  static const _types = <int, String>{
    1: 'Покупка автомобиля',
    2: 'Ремонт автомобиля',
    3: 'Ремонт кузова',
    4: 'Техосмотр',
    5: 'Обратный звонок',
    6: 'Запись на СТО',
    7: 'Консультация',
    8: 'Заявка на звонок',
    9: 'Тест-драйв',
    10: 'Резерв автомобиля',
    11: 'Консультация по автомобилю',
    12: 'Подбор автомобиля',
  };

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<OrdersBloc, OrdersState>(
      listenWhen: (previous, current) =>
          current.maybeWhen(created: (_) => true, orElse: () => false),
      listener: (context, state) {
        ScaffoldMessenger.of(context).showSnackBar(
          AppSnackBar.success('Заявка успешно создана.'),
        );
        Navigator.pop(context);
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Новая заявка')),
        body: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              DropdownButtonFormField<int>(
                initialValue: _type,
                decoration: const InputDecoration(labelText: 'Тип заявки'),
                items: _types.entries
                    .map(
                      (entry) => DropdownMenuItem(
                        value: entry.key,
                        child: Text(entry.value),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) setState(() => _type = value);
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Имя или тема заявки',
                ),
                textCapitalization: TextCapitalization.sentences,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _phoneController,
                decoration: const InputDecoration(labelText: 'Телефон'),
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: 'Описание'),
                minLines: 4,
                maxLines: 6,
                textCapitalization: TextCapitalization.sentences,
              ),
              const SizedBox(height: 24),
              BlocBuilder<OrdersBloc, OrdersState>(
                builder: (context, state) {
                  final isSubmitting = state.maybeWhen(
                    submitting: () => true,
                    orElse: () => false,
                  );
                  final error = state.maybeWhen(
                    error: (message) => message,
                    orElse: () => null,
                  );
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (error != null) ...[
                        Text(error, style: const TextStyle(color: Colors.red)),
                        const SizedBox(height: 12),
                      ],
                      FilledButton(
                        onPressed: isSubmitting ? null : _submit,
                        child: isSubmitting
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text('Отправить заявку'),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<OrdersBloc>().add(
      OrdersEvent.createOrder(
        CreateOrderInput(
          type: _type,
          name: _optionalValue(_nameController.text),
          phone: _optionalValue(_phoneController.text),
          description: _optionalValue(_descriptionController.text),
        ),
      ),
    );
  }

  String? _optionalValue(String value) {
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}

class _OrdersError extends StatelessWidget {
  const _OrdersError({required this.message, required this.onRetry});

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

/// Подписи — как в админке (`TicketStatus::getName` на бэкенде).
String _statusLabel(String? status) => switch (status) {
  'NEW' => 'Новый',
  'OPENED' => 'Зарезервирован',
  'SEEN' => 'Просмотрен',
  'IN_PROGRESS' => 'Проводится проверка',
  'WAITING_PAYMENT' => 'Ожидает оплаты',
  'CLOSED' => 'Закрыт',
  'REOPENED' => 'Переоткрыт',
  _ => status ?? 'Статус не указан',
};

String _formatDate(String value) {
  final date = DateTime.tryParse(value)?.toLocal();
  if (date == null) return value;
  final day = date.day.toString().padLeft(2, '0');
  final month = date.month.toString().padLeft(2, '0');
  return '$day.$month.${date.year}';
}
