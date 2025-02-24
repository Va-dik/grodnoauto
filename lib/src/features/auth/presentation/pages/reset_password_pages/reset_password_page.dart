import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/presentation/widgets/text_fields/custom_text_field.dart';
import 'package:grodno_sto/src/features/auth/data/repositories/validator_repository.dart';
import 'package:grodno_sto/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:grodno_sto/src/features/auth/presentation/widgets/auth_back_button/auth_back_button.dart';
import 'package:iconsax/iconsax.dart';

class ResetPasswordPage extends StatelessWidget {
  ResetPasswordPage({super.key, required this.validator});
  final ValidatorRepository validator;

  String email = '';

  @override
  Widget build(BuildContext context) {
    final forgetPasswordKey = GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(leading: const AuthBackButton()),
      body: Align(
        alignment: const Alignment(0, -0.35),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 8,
              children: [
                /// Headings
                Text(
                  'Восстановление пароля',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  'Не волнуйтесь, иногда люди могут что-то забыть. Введите свой адрес электронной почты, и мы отправим вам новый пароль.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 8),

                /// TextField
                Form(
                  key: forgetPasswordKey,
                  child: CustomTextField(
                    validator: (value) => validator.validateEmail(value),
                    useDebounce: false,
                    onChanged: (value) => email = value!,
                    label: 'E-mail',
                    prefixIcon: const Icon(Iconsax.direct),
                  ),
                ),

                const SizedBox(height: 8),

                /// Submit Button
                ElevatedButton(
                  child: const Text('Отправить'),
                  onPressed: () {
                    if (forgetPasswordKey.currentState!.validate()) {
                      context
                          .read<AuthBloc>()
                          .add(AuthEvent.resetPasswordSubmit(email: email));
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
