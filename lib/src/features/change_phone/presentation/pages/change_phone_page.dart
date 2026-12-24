import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/core/presentation/widgets/app_snack_bar/app_snack_bar.dart';
import 'package:grodno_sto/src/core/presentation/widgets/custom_app_bar/custom_app_bar.dart';
import 'package:grodno_sto/src/features/profile/presentation/bloc/profile_bloc.dart';

class ChangePhonePage extends StatefulWidget {
  const ChangePhonePage({super.key});

  @override
  State<ChangePhonePage> createState() => _ChangePhonePageState();
}

class _ChangePhonePageState extends State<ChangePhonePage> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _smsController = TextEditingController();
  bool _isSmsStep = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _smsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return BlocConsumer<ProfileBloc, ProfileState>(
      listenWhen: (previous, current) => current.maybeWhen(
        phoneCodeSent: (_, _, message, _) => message.isNotEmpty,
        phoneUpdated: (_, _, _) => true,
        ready: (_, _, _, message) => message != null,
        orElse: () => false,
      ),
      listener: (context, state) {
        final message = state.maybeWhen(
          phoneCodeSent: (_, _, message, _) => message,
          phoneUpdated: (_, _, message) => message,
          ready: (_, _, _, message) => message,
          orElse: () => null,
        );
        if (message != null) {
          ScaffoldMessenger.of(context)
              .showSnackBar(AppSnackBar.custom(message: message));
        }
        state.whenOrNull(
          phoneCodeSent: (_, _, message, _) {
            if (message.isNotEmpty) setState(() => _isSmsStep = true);
          },
          phoneUpdated: (_, _, _) => Navigator.pop(context),
        );
      },
      builder: (context, state) {
        final isBusy = state.maybeWhen(
          ready: (_, _, isBusy, _) => isBusy,
          phoneCodeSent: (_, _, _, isBusy) => isBusy,
          orElse: () => false,
        );
        final inlineError = state.maybeWhen(
          phoneCodeSent: (_, _, message, _) => message,
          ready: (_, _, _, message) => message,
          orElse: () => null,
        );
        return Scaffold(
          appBar: const CustomAppBar(title: null),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: AdaptiveContent(
              maxWidth: AdaptiveLayout.formMaxWidth,
              child: Form(
              key: _formKey,
              child: ListView(
                children: [
                  Text(
                    'Изменить номер телефона',
                    style: textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    _isSmsStep
                        ? 'Введите код из SMS'
                        : 'Укажите номер телефона',
                    style: textTheme.titleMedium,
                  ),
                  const SizedBox(height: 16),
                  if (!_isSmsStep)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black26),
                            borderRadius: BorderRadius.circular(8),
                            color: Colors.white,
                          ),
                          child: Text('+375', style: textTheme.bodyLarge),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextFormField(
                            controller: _phoneController,
                            keyboardType: TextInputType.phone,
                            maxLength: 9,
                            decoration: InputDecoration(
                              hintText: 'Номер телефона',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                vertical: 14,
                                horizontal: 16,
                              ),
                            ),
                            validator: (value) {
                              final digits = (value ?? '').replaceAll(
                                RegExp(r'\D'),
                                '',
                              );
                              return digits.length == 9
                                  ? null
                                  : 'Введите 9 цифр номера';
                            },
                          ),
                        ),
                      ],
                    )
                  else
                    TextFormField(
                      controller: _smsController,
                      keyboardType: TextInputType.number,
                      maxLength: 4,
                      decoration: InputDecoration(
                        labelText: 'Код из СМС',
                        hintText: '0000',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 16,
                        ),
                      ),
                      validator: (value) =>
                          value?.trim().length == 4 ? null : 'Введите 4 цифры',
                    ),
                  if (inlineError != null && inlineError.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      inlineError,
                      style: TextStyle(
                        color: state.maybeWhen(
                          phoneCodeSent: (_, _, _, isBusy) =>
                              isBusy ? Colors.black : Colors.red,
                          orElse: () => Colors.red,
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF295EFF),
                      ),
                      onPressed: isBusy ? null : _submit,
                      child: isBusy
                          ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              _isSmsStep ? 'Подтвердить' : 'Далее',
                              style: textTheme.titleLarge?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                    ),
                  ),
                  if (_isSmsStep) ...[
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: isBusy
                          ? null
                          : () => context.read<ProfileBloc>().add(
                              const ProfileEvent.resendPhoneCode(),
                            ),
                      child: const Text('Отправить код повторно'),
                    ),
                  ],
                  const SizedBox(height: 24),
                  Text(
                    _isSmsStep
                        ? 'Код действует 5 минут. Если SMS не пришло, запросите новый код.'
                        : 'На новый номер будет отправлено SMS с кодом подтверждения.',
                    style: textTheme.titleSmall?.copyWith(height: 1.2),
                  ),
                ],
              ),
            )),
          ),
        );
      },
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    if (_isSmsStep) {
      context.read<ProfileBloc>().add(
        ProfileEvent.verifyPhoneChange(_smsController.text.trim()),
      );
      return;
    }
    final digits = _phoneController.text.replaceAll(RegExp(r'\D'), '');
    context.read<ProfileBloc>().add(
      ProfileEvent.requestPhoneChange('+375$digits'),
    );
  }
}
