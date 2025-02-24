import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/components/style/buttons_style/elevation_button_style.dart';
import 'package:grodno_sto/src/core/presentation/widgets/text_fields/custom_text_field.dart';
import 'package:grodno_sto/src/features/auth/data/repositories/validator_repository.dart';
import 'package:grodno_sto/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:grodno_sto/src/features/auth/presentation/widgets/auth_back_button/auth_back_button.dart';
import 'package:iconsax/iconsax.dart';

class EmailVerificationPage extends StatelessWidget {
  EmailVerificationPage({super.key, required this.validator});

  final ValidatorRepository validator;
  final GlobalKey<FormState> verificateFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    String code = '';
    String email = '';

    context
        .read<AuthBloc>()
        .state
        .whenOrNull(emailVerification: (userEmail) => email = userEmail);

    return Scaffold(
      appBar: AppBar(
        leading: AuthBackButton(
          onPressed: () =>
              context.read<AuthBloc>().add(const AuthEvent.signOut()),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Align(
          alignment: const Alignment(0, -0.35),
          child: SingleChildScrollView(
            child: Column(
              spacing: 16,
              children: [
                Text(
                  'Проверьте свою почту',
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                Text(
                  email,
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
                Form(
                  key: verificateFormKey,
                  child: CustomTextField(
                    label: 'Введите код из письма',
                    prefixIcon: const Icon(Iconsax.code),
                    validator: (value) =>
                        validator.validateEmptyText('Код', value),
                    useDebounce: false,
                    onChanged: (value) {
                      if (value != null) {
                        code = value;
                      }
                    },
                  ),
                ),
                Column(
                  spacing: 8,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(MediaQuery.of(context).size.width, 0),
                      ),
                      onPressed: () {
                        if (verificateFormKey.currentState!.validate()) {
                          context
                              .read<AuthBloc>()
                              .add(AuthEvent.verifyEmailSubmit(code: code));
                        }
                      },
                      child: const Text('Продолжить'),
                    ),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        minimumSize: Size(MediaQuery.of(context).size.width, 0),
                      ),
                      onPressed: () => context
                          .read<AuthBloc>()
                          .add(const AuthEvent.resendVerificationCode()),
                      child: const Text('Отправить код повторно'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
