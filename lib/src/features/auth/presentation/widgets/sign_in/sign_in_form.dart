import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/data/models/sign_in_model/sign_in_model.dart';
import 'package:grodno_sto/src/core/presentation/widgets/text_fields/custom_text_field.dart';
import 'package:grodno_sto/src/features/auth/data/repositories/validator_repository.dart';
import 'package:grodno_sto/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:iconsax/iconsax.dart';

class SignInForm extends StatelessWidget {
  SignInForm({super.key, required this.validator});

  final ValidatorRepository validator;

  GlobalKey<FormState> signInFormKey = GlobalKey<FormState>();

  String email = '';

  String password = '';

  @override
  Widget build(BuildContext context) {
    return Form(
      key: signInFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          ///Email
          CustomTextField(
            validator: (value) => validator.validateEmail(value),
            onChanged: (value) {
              if (value != null) {
                email = value;
              }
            },
            prefixIcon: const Icon(Iconsax.direct_right),
            label: 'E-mail',
          ),

          ///Password
          CustomTextField.password(
            validator: (value) => validator.validateEmptyText('Пароль', value),
            onChanged: (value) {
              if (value != null) {
                password = value;
              }
            },
            label: 'Пароль',
          ),

          ///Forget Password
          Align(
            alignment: Alignment.centerRight,
            child: CupertinoButton(
              padding: EdgeInsets.zero,
              sizeStyle: CupertinoButtonSize.large,
              onPressed: () => context.read<AuthBloc>().add(
                    const AuthEvent.stateSwitcher(
                      pageState: AuthState.resetPassword(),
                    ),
                  ),
              child: const Text(
                'Забыли пароль?',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.1),
              ),
            ),
          ),

          ///Sing In Button
          ElevatedButton(
              onPressed: () async {
                if (signInFormKey.currentState!.validate()) {
                  print(email);
                  print(password);
                  context.read<AuthBloc>().add(
                        AuthEvent.signInSubmit(
                          signInModel: SignInModel(
                            email: email,
                            password: password,
                          ),
                        ),
                      );
                }
              },
              child: const Text('Войти')),

          OutlinedButton(
            onPressed: () => context.read<AuthBloc>().add(
                  const AuthEvent.stateSwitcher(
                    pageState: AuthState.signUp(),
                  ),
                ),
            child: const Text('Регистрация'),
          ),
        ],
      ),
    );
  }
}
