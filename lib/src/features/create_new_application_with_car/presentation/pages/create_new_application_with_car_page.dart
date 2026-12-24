import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:image_picker/image_picker.dart';
import 'package:grodno_sto/src/core/presentation/widgets/app_snack_bar/app_snack_bar.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:grodno_sto/src/features/auth/presentation/widgets/guest_access_page.dart';
import 'package:grodno_sto/src/features/orders/data/datasources/remote/orders_remote_datasource.dart';
import 'package:grodno_sto/src/features/orders/data/repositories/orders_repository_impl.dart';
import 'package:grodno_sto/src/features/garage/domain/entities/garage_car.dart';
import 'package:grodno_sto/src/features/orders/domain/entities/create_order_input.dart';
import 'package:grodno_sto/src/features/orders/presentation/bloc/orders_bloc.dart';
import 'package:grodno_sto/src/features/create_new_application/presentation/pages/create_new_application_page.dart';
import 'package:grodno_sto/src/features/create_new_application_with_car/presentation/widgets/contact_info.dart';
import 'package:grodno_sto/src/features/create_new_application_with_car/presentation/widgets/media_uploader_container.dart';
import 'package:grodno_sto/src/features/create_new_application_with_car/presentation/widgets/problem_description_field.dart';
import 'package:grodno_sto/src/features/create_new_application_with_car/presentation/widgets/submit_button.dart';

part '../widgets/_vehicle_selector.dart';

class CreateNewApplicationWithCarPage extends StatelessWidget {
  const CreateNewApplicationWithCarPage({super.key, this.selectedCar});

  final GarageCar? selectedCar;

  @override
  Widget build(BuildContext context) {
    if (!isAuthenticated(context)) {
      return const GuestAccessPage(
        title: 'Создание заявки',
        message: 'Войдите, чтобы отправить заявку.',
      );
    }

    return BlocProvider(
      create: (_) => OrdersBloc(
        ordersRepository: OrdersRepositoryImpl(
          remoteDataSource: OrdersRemoteDataSourceImpl(apiClient: ApiClient()),
        ),
      ),
      child: _CreateNewApplicationWithCarView(selectedCar: selectedCar),
    );
  }
}

class _CreateNewApplicationWithCarView extends StatefulWidget {
  const _CreateNewApplicationWithCarView({required this.selectedCar});

  final GarageCar? selectedCar;

  @override
  State<_CreateNewApplicationWithCarView> createState() =>
      _CreateNewApplicationWithCarViewState();
}

class _CreateNewApplicationWithCarViewState
    extends State<_CreateNewApplicationWithCarView> {
  final TextEditingController _descriptionController = TextEditingController();
  List<XFile> _media = [];

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  void _submit() {
    final carId = widget.selectedCar?.id;
    context.read<OrdersBloc>().add(
      OrdersEvent.createOrder(
        CreateOrderInput(
          type: 2,
          carId: carId != null && carId > 0 ? carId : null,
          name: 'Оценка ремонта',
          description: _optionalValue(_descriptionController.text),
          mediaPaths: _media.map((file) => file.path).toList(),
        ),
      ),
    );
  }

  String? _optionalValue(String value) {
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrdersBloc, OrdersState>(
      listenWhen: (previous, current) =>
          current.maybeWhen(created: (_) => true, orElse: () => false),
      listener: (context, state) {
        ScaffoldMessenger.of(context).showSnackBar(
          AppSnackBar.success('Заявка успешно отправлена.'),
        );
        Navigator.pop(context);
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

        return Scaffold(
          appBar: const CustomAppBar(title: null),
          body: AdaptiveContent(
            maxWidth: AdaptiveLayout.formMaxWidth,
            child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              spacing: 16,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Создать новую заявку',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                const ContactInfo(),
                _VehicleSelector(selectedCar: widget.selectedCar),
                ProblemDescriptionField(
                  hintText: 'Добавьте информацию о возникшей проблеме.',
                  controller: _descriptionController,
                ),
                MediaUploaderContainer(
                  onMediaChanged: (media) => _media = media,
                ),
                if (error != null)
                  Text(error, style: const TextStyle(color: Colors.red)),
                SubmitButton(onPressed: _submit, isSubmitting: isSubmitting),
              ],
            ),
          )),
        );
      },
    );
  }
}
