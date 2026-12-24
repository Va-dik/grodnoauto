import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/components/style/buttons_style/dialog_action_button_style.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:grodno_sto/src/features/auth/presentation/widgets/guest_access_page.dart';
import 'package:grodno_sto/src/features/garage/data/datasources/remote/garage_remote_data_source.dart';
import 'package:grodno_sto/src/features/garage/data/repositories/garage_repository_impl.dart';
import 'package:grodno_sto/src/features/garage/presentation/bloc/garage_bloc.dart';
import 'package:grodno_sto/src/features/garage/presentation/pages/empty_garage.dart';
import 'package:grodno_sto/src/features/garage/presentation/widgets/car_info_card.dart';

class GaragePage extends StatelessWidget {
  const GaragePage({super.key});

  @override
  Widget build(BuildContext context) {
    if (!isAuthenticated(context)) {
      return const GuestAccessPage(
        title: 'Гараж автомобилей',
        message: 'Войдите, чтобы просматривать свой гараж.',
      );
    }

    final repository = GarageRepositoryImpl(
      remoteDataSource: GarageRemoteDataSourceImpl(apiClient: ApiClient()),
    );
    return BlocProvider(
      create: (_) =>
          GarageBloc(repository: repository)
            ..add(const GarageEvent.loadGarage()),
      child: const GarageView(),
    );
  }
}

class GarageView extends StatelessWidget {
  const GarageView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: const CustomAppBar(title: null),
    body: BlocBuilder<GarageBloc, GarageState>(
      builder: (context, state) => state.when(
        initial: () => const Center(child: CircularProgressIndicator()),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (message) => _GarageError(message: message),
        loaded: (cars) => cars.isEmpty
            ? const EmptyGarage()
            : AdaptiveContent(
                child: RefreshIndicator(
                onRefresh: () async {
                  final bloc = context.read<GarageBloc>();
                  bloc.add(const GarageEvent.loadGarage());
                  await bloc.stream.firstWhere(
                    (state) => state.maybeWhen(
                      loaded: (_) => true,
                      error: (_) => true,
                      orElse: () => false,
                    ),
                  );
                },
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Text(
                      'Ваш гараж',
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    const SizedBox(height: 8),
                    ...cars.map((car) => CarInfoCard(car: car)),
                  ],
                ),
              )),
      ),
    ),
    floatingActionButton: BlocBuilder<GarageBloc, GarageState>(
      builder: (context, state) => state.maybeWhen(
        loaded: (_) => FloatingActionButton(
          backgroundColor: const Color.fromARGB(255, 0, 0, 0),
          foregroundColor: const Color.fromRGBO(255, 255, 255, 1),
          onPressed: () => _showAddCarDialog(context),
          tooltip: 'Добавить автомобиль',
          child: const Icon(Icons.add),
        ),
        orElse: () => const SizedBox(),
      ),
    ),
  );

  Future<void> _showAddCarDialog(BuildContext context) async {
    final vin = await showDialog<String>(
      context: context,
      builder: (_) => const _AddCarDialog(),
    );
    if (vin == null || !context.mounted) return;
    context.read<GarageBloc>().add(GarageEvent.addCar(vin));
  }
}

class _AddCarDialog extends StatefulWidget {
  const _AddCarDialog();

  @override
  State<_AddCarDialog> createState() => _AddCarDialogState();
}

class _AddCarDialogState extends State<_AddCarDialog> {
  final TextEditingController _vinController = TextEditingController();

  @override
  void dispose() {
    _vinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Добавить автомобиль'),
    content: TextField(
      controller: _vinController,
      textCapitalization: TextCapitalization.characters,
      decoration: const InputDecoration(labelText: 'VIN-номер'),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        style: DialogActionButtonStyle.secondaryText,
        child: const Text('Отмена'),
      ),
      FilledButton(
        style: DialogActionButtonStyle.primaryFilled,
        onPressed: () {
          final vin = _vinController.text.trim();
          if (vin.isNotEmpty) Navigator.pop(context, vin);
        },
        child: const Text('Добавить'),
      ),
    ],
  );
}

class _GarageError extends StatelessWidget {
  const _GarageError({required this.message});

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
            onPressed: () =>
                context.read<GarageBloc>().add(const GarageEvent.loadGarage()),
            icon: const Icon(Icons.refresh),
            label: const Text('Повторить'),
          ),
        ],
      ),
    ),
  );
}
