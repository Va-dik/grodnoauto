import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:grodno_sto/src/features/auth/presentation/bloc/sms_auth_bloc.dart';

bool isAuthenticated(BuildContext context) => context
    .read<SmsAuthBloc>()
    .state
    .maybeWhen(authenticated: (_) => true, orElse: () => false);

class GuestAccessPage extends StatelessWidget {
  const GuestAccessPage({
    super.key,
    this.title = 'Доступно после входа',
    this.message = 'Войдите или зарегистрируйтесь, чтобы продолжить.',
    this.showBackButton = true,
  });

  final String title;
  final String message;
  final bool showBackButton;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: CustomAppBar(title: title, showBackButton: showBackButton),
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AdaptiveLayout.dialogMaxWidth,
            ),
            child: GuestAccessPanel(message: message),
          ),
        ),
      ),
    ),
  );
}

class GuestAccessPanel extends StatelessWidget {
  const GuestAccessPanel({
    super.key,
    this.title,
    this.message = 'Войдите или зарегистрируйтесь, чтобы продолжить.',
  });

  final String? title;
  final String message;

  @override
  Widget build(BuildContext context) => Card(
    // Белый, а не тематический светло-фиолетовый.
    color: Colors.white,
    surfaceTintColor: Colors.transparent,
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null) ...[
            Text(title!, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
          ],
          Text(message),
          const SizedBox(height: 16),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            onPressed: () =>
                context.read<SmsAuthBloc>().add(const SmsAuthEvent.showLogin()),
            child: const Text('Авторизоваться'),
          ),
        ],
      ),
    ),
  );
}
