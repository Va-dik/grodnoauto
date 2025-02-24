import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/presentation/widgets/dialogs/custom_dialog.dart';
import 'package:grodno_sto/src/core/presentation/widgets/navigation_widget/navigation_widget.dart';
import 'package:grodno_sto/src/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:grodno_sto/src/features/auth/data/repositories/validator_repository.dart';
import 'package:grodno_sto/src/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:grodno_sto/src/features/auth/presentation/pages/email_verifivation_page/email_verification_page.dart';
import 'package:grodno_sto/src/features/auth/presentation/pages/reset_password_pages/reset_password_page.dart';
import 'package:grodno_sto/src/features/auth/presentation/pages/sign_in_page/sign_in_page.dart';
import 'package:grodno_sto/src/features/auth/presentation/pages/sign_up_page/sign_up_page.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AuthBloc>(
      // Создание экземпляра блока AuthBloc и передача в него в качестве параметра репозиторий AuthRepository
      create: (context) => AuthBloc(authRepository: AuthRepositoryImpl())
        ..add(const AuthEvent.checkAuth()),

      // BlocConsumer - это виджет, который позволяет нам отслеживать изменения состояния блока и выполнять определенные действия в зависимости от этих изменений.
      // Похож на BlocBuilder, но позволяет также реагировать на изменения состояния блока с помощью параметра listener.
      // По сути он объединяет BlocBuilder и BlocListener в одном виджете (для удобства).
      child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) async {
            await state.whenOrNull(
              authorized: (user) async {
                await Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const NavigationWidget(),
                  ),
                  (route) => false,
                );
              },
              showDialog: (messageDialog, pageState) async => await showDialog(
                context: context,
                builder: (context) => CustomDialog(
                  messageDialogModel: messageDialog,
                ),
              ).then((_) {
                if (pageState != null) {
                  context
                      .read<AuthBloc>()
                      .add(AuthEvent.stateSwitcher(pageState: pageState));
                }
              }),
            );
          },
          // Позволяет нам указать, когда необходимо перестроить виджет.
          // Это может быть полезным, если хочешь избежать перестроения виджета, когда состояние блока не изменилось.
          // Если хотим, чтобы дерево перестроилось, то нужно возвращаться true, если нет, то false.
          // По умолчанию возвращается true (всегда перестраивается).
          buildWhen: (previous, current) => current.maybeWhen(
                authorized: (_) => false,
                showDialog: (_, __) => false,
                orElse: () => true,
              ),

          // Позволяет нам указать, какой виджет необходимо отобразить в зависимости от состояния блока.
          builder: (context, state) {
            // Эта конструкция сгенерирована с помощью плагина Freezed (auth/data/models/auth_state.dart, auth/data/models/auth_state.freezed.dart)
            return state.when(
              signIn: () => const SignInPage(
                validator: ValidatorRepository(),
              ),
              signUp: () => const SignUpPage(),
              resetPassword: () =>
                  ResetPasswordPage(validator: const ValidatorRepository()),
              emailVerification: (email) =>
                  EmailVerificationPage(validator: const ValidatorRepository()),
              loading: () => const Scaffold(
                  body: Center(child: CircularProgressIndicator())),
              showDialog: (_, __) => const SizedBox(),
              authorized: (user) => const SizedBox(),
            );
          }),
    );
  }
}
