import 'package:flutter/material.dart';
import 'package:grodno_sto/src/features/auth/data/repositories/validator_repository.dart';
import 'package:grodno_sto/src/features/auth/presentation/widgets/sign_in/sign_in_form.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key, required this.validator});
  final ValidatorRepository validator;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SafeArea(
          child: Align(
            alignment: const Alignment(0, -0.3),
            child: SingleChildScrollView(
              child: Column(
                spacing: 32,
                children: [
                  Text(
                    'Добро пожаловать!',
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  SignInForm(validator: validator),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
