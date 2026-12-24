import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/core/presentation/widgets/navigation_widget/app_logo/app_logo.dart';
import 'package:grodno_sto/src/core/presentation/widgets/text_fields/custom_text_field.dart';
import 'package:grodno_sto/src/features/auth/data/dto/auth_request_dto.dart';
import 'package:grodno_sto/src/features/auth/data/repositories/validator_repository.dart';
import 'package:grodno_sto/src/features/auth/presentation/bloc/sms_auth_bloc.dart';
import 'package:iconsax/iconsax.dart';

class SmsVerificationPage extends StatefulWidget {
  const SmsVerificationPage({
    required this.phone,
    required this.isRegistration,
    super.key,
  });

  final String phone;
  final bool isRegistration;

  @override
  State<SmsVerificationPage> createState() => _SmsVerificationPageState();
}

class _SmsVerificationPageState extends State<SmsVerificationPage> {
  static const _resendCooldown = Duration(minutes: 1);

  final _formKey = GlobalKey<FormState>();
  final _validator = const ValidatorRepository();
  String _code = '';
  Timer? _resendTimer;
  int _secondsUntilResend = _resendCooldown.inSeconds;
  bool _hasAcceptedConsent = false;
  bool _isVerifying = false;
  bool _isResending = false;

  @override
  void initState() {
    super.initState();
    _scheduleResendTimer();
  }

  @override
  void dispose() {
    _resendTimer?.cancel();
    super.dispose();
  }

  void _startResendCooldown() {
    _resendTimer?.cancel();
    if (!mounted) return;
    setState(() => _secondsUntilResend = _resendCooldown.inSeconds);
    _scheduleResendTimer();
  }

  void _scheduleResendTimer() {
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_secondsUntilResend <= 1) {
        timer.cancel();
        setState(() => _secondsUntilResend = 0);
      } else {
        setState(() => _secondsUntilResend--);
      }
    });
  }

  String? _validateCode(String? value) {
    final emptyError = _validator.validateEmptyText('Код', value);
    if (emptyError != null) return emptyError;
    final code = value?.trim() ?? '';
    if (code.isEmpty) return 'Введите код';
    if (!RegExp(r'^\d+$').hasMatch(code)) {
      return 'Код должен состоять только из цифр';
    }
    // Точная длина кода в приложении нигде не задана, поэтому диапазон,
    // а не одно число: верный код не отрежем, мусор не отправим.
    if (code.length < 4 || code.length > 8) {
      return 'Проверьте код из SMS';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SmsAuthBloc, SmsAuthState>(
      listenWhen: (previous, current) => current.maybeWhen(
        codeSent: (_, _) => true,
        failure: (_, _, _) => true,
        orElse: () => false,
      ),
      listener: (context, state) {
        state.maybeWhen(
          codeSent: (_, _) {
            if (!_isResending) return;
            _isResending = false;
            // Cooldown перезапускаем только после успешной повторной
            // отправки, а не в момент нажатия кнопки.
            _startResendCooldown();
          },
          failure: (_, _, _) {
            if (!mounted) return;
            // Запрос упал: cooldown не трогаем, кнопки снова доступны.
            setState(() {
              _isResending = false;
              _isVerifying = false;
            });
          },
          orElse: () {},
        );
      },
      child: Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.read<SmsAuthBloc>().add(
            widget.isRegistration
                ? const SmsAuthEvent.showRegistration()
                : const SmsAuthEvent.showLogin(),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Align(
          alignment: const Alignment(0, -0.3),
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
                spacing: 16,
                children: [
                  const AppLogo(),
                  Text(
                    'Введите код из SMS',
                    style: Theme.of(context).textTheme.headlineMedium,
                    textAlign: TextAlign.center,
                  ),
                  Text(widget.phone, textAlign: TextAlign.center),
                  CustomTextField(
                    label: 'Код',
                    prefixIcon: const Icon(Iconsax.code),

                    onChanged: (value) => _code = value ?? '',
                    validator: _validateCode,
                    useDebounce: false,
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(244, 244, 244, 1),
                      borderRadius: BorderRadius.all(Radius.circular((8))),
                    ),
                    child: Row(
                      children: [
                        Checkbox(
                          value: _hasAcceptedConsent,
                          onChanged: (value) => setState(
                            () => _hasAcceptedConsent = value ?? false,
                          ),
                          activeColor: Colors.black,
                        ),
                        Flexible(
                          child: Text(
                            'Я подтверждаю, что ознакомлен(а) с Условиями '
                            'обработки персональных данных и даю своё согласие '
                            'на их обработку.',
                          ),
                        ),
                      ],
                    ),
                  ),
                  Opacity(
                    opacity:
                        _hasAcceptedConsent && !_isVerifying && !_isResending
                        ? 1
                        : 0.5,
                    child: IgnorePointer(
                      ignoring:
                          !_hasAcceptedConsent || _isVerifying || _isResending,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        onPressed: _isVerifying || _isResending
                            ? null
                            : () {
                                if (_formKey.currentState!.validate()) {
                                  setState(() => _isVerifying = true);
                                  final request = VerifyCodeRequestDto(
                                    phone: widget.phone,
                                    code: _code.trim(),
                                  );
                                  context.read<SmsAuthBloc>().add(
                                    widget.isRegistration
                                        ? SmsAuthEvent.verifyRegistration(
                                            request: request,
                                          )
                                        : SmsAuthEvent.verifyLogin(
                                            request: request,
                                          ),
                                  );
                                }
                              },
                        child: const Text('Продолжить'),
                      ),
                    ),
                  ),
                  if (_secondsUntilResend == 0)
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      onPressed: _isResending || _isVerifying
                          ? null
                          : () {
                              // Cooldown стартует в BlocListener после
                              // успешного codeSent; при failure кнопка
                              // останется доступной.
                              setState(() => _isResending = true);
                              context.read<SmsAuthBloc>().add(
                                SmsAuthEvent.resendCode(
                                  request: ResendCodeRequestDto(
                                    type: widget.isRegistration
                                        ? 'registration'
                                        : 'login',
                                    phone: widget.phone,
                                  ),
                                ),
                              );
                            },
                      child: const Text('Отправить код повторно'),
                    )
                  else
                    Text(
                      'Повторная отправка кода через '
                      '${(_secondsUntilResend ~/ 60).toString().padLeft(2, '0')}:'
                      '${(_secondsUntilResend % 60).toString().padLeft(2, '0')}',
                      textAlign: TextAlign.center,
                    ),
                ],
              ),
            ),
          )),
        ),
      ),
      ),
    );
  }
}
