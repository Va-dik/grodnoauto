import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/presentation/widgets/app_snack_bar/app_snack_bar.dart';
import 'package:grodno_sto/src/core/presentation/widgets/navigation_widget/navigation_widget.dart';
import 'package:grodno_sto/src/features/auth/presentation/bloc/sms_auth_bloc.dart';
import 'package:grodno_sto/src/features/auth/presentation/pages/sms_sign_in_page/sms_sign_in_page.dart';
import 'package:grodno_sto/src/features/auth/presentation/pages/sms_sign_up_page/sms_sign_up_page.dart';
import 'package:grodno_sto/src/features/auth/presentation/pages/sms_verification_page/sms_verification_page.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SmsAuthBloc, SmsAuthState>(
      listener: (context, state) {
        state.whenOrNull(
          authenticated: (user) {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const NavigationWidget()),
              (route) => false,
            );
          },
          guest: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const NavigationWidget()),
              (route) => false,
            );
          },
          failure: (message, _, _) =>
              ScaffoldMessenger.of(context)
                  .showSnackBar(AppSnackBar.error(message)),
        );
      },
      // Пока идёт проверка кода, экран ввода кода не заменяем спиннером:
      // иначе при неверном коде теряются введённый код, галочка согласия
      // и таймер повторной отправки. Кнопки на экране сами блокируются
      // на время запроса.
      buildWhen: (previous, current) {
        final wasOnCodeScreen = previous.maybeWhen(
          codeSent: (_, _) => true,
          failure: (_, _, phone) => phone != null,
          orElse: () => false,
        );
        final isLoading = current.maybeWhen(
          loading: () => true,
          orElse: () => false,
        );
        return !(wasOnCodeScreen && isLoading);
      },

      // Позволяет нам указать, какой виджет необходимо отобразить в зависимости от состояния блока.
      builder: (context, state) {
        // Эта конструкция сгенерирована с помощью плагина Freezed (auth/data/models/auth_state.dart, auth/data/models/auth_state.freezed.dart)
        return state.when(
          unauthenticated: () => const SmsSignInPage(),
          guest: () => const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          ),
          registration: () => const SmsSignUpPage(),
          loading: () =>
              const Scaffold(body: Center(child: CircularProgressIndicator())),
          codeSent: (phone, isRegistration) =>
              SmsVerificationPage(phone: phone, isRegistration: isRegistration),
          authenticated: (_) => const SizedBox(),
          // Ошибка на экране кода (неверный код) — остаёмся на нём,
          // ошибка запроса кода — возвращаемся к вводу номера/анкете.
          failure: (_, isRegistration, phone) => phone != null
              ? SmsVerificationPage(phone: phone, isRegistration: isRegistration)
              : isRegistration
              ? const SmsSignUpPage()
              : const SmsSignInPage(),

        );
      },
    );
  }
}
