import 'package:flutter/material.dart';
import 'package:grodno_sto/src/features/auth/presentation/widgets/auth_back_button/auth_back_button.dart';
import 'package:grodno_sto/src/features/auth/presentation/widgets/sign_up/sign_up_form.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(leading: const AuthBackButton()),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(
          child: Column(
            spacing: 32,
            children: [
              Text(
                'Регистрация',
                style: Theme.of(context).textTheme.headlineLarge,
              ),

              ///Form
              const Padding(
                padding: EdgeInsets.only(bottom: 40),
                child: SignUpForm(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
