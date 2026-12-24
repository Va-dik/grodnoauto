import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:grodno_sto/src/core/presentation/widgets/navigation_widget/app_logo/app_logo.dart';
import 'package:grodno_sto/src/core/presentation/widgets/text_fields/custom_text_field.dart';
import 'package:grodno_sto/src/features/auth/data/repositories/validator_repository.dart';
import 'package:grodno_sto/src/features/auth/presentation/bloc/sms_auth_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class SmsSignInPage extends StatefulWidget {
  const SmsSignInPage({super.key});

  @override
  State<SmsSignInPage> createState() => _SmsSignInPageState();
}

class _SmsSignInPageState extends State<SmsSignInPage> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController(text: '+375');
  final _validator = const ValidatorRepository();

  final _phoneFormatter = MaskTextInputFormatter(
    mask: '+375#########',
    filter: {'#': RegExp(r'[0-9]')},
  );

  bool get _isPhoneComplete =>
      RegExp(r'^\+375\d{9}$').hasMatch(_phoneController.text);

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Navigator.canPop(context)
          ? const CustomAppBar(title: null)
          : null,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Align(
          alignment: const Alignment(0, -0.1),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AdaptiveLayout.formMaxWidth,
            ),
            child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const AppLogo(),
                  const SizedBox(height: 24),
                  Text(
                    'Добро пожаловать!',
                    style: Theme.of(context).textTheme.headlineLarge,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  CustomTextField(
                    label: 'Телефон',
                    prefixIcon: const Icon(Iconsax.call),
                    controller: _phoneController,
                    inputFormatters: [_phoneFormatter],
                    onChanged: (_) => setState(() {}),
                    validator: (value) =>
                        _validator.validateEmptyText('Телефон', value),
                  ),
                  const SizedBox(height: 20),
                  Opacity(
                    opacity: _isPhoneComplete ? 1 : 0.5,
                    child: IgnorePointer(
                      ignoring: !_isPhoneComplete,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            context.read<SmsAuthBloc>().add(
                              SmsAuthEvent.requestLoginCode(
                                phone: _phoneController.text,
                              ),
                            );
                          }
                        },
                        child: const Text('Получить код'),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    onPressed: () => context.read<SmsAuthBloc>().add(
                      const SmsAuthEvent.showRegistration(),
                    ),
                    child: const Text('Регистрация'),
                  ),
                ],
              ),
            ),
          )),
        ),
      ),
    );
  }
}
