import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/features/auth/presentation/bloc/auth_bloc.dart';

class AuthBackButton extends StatelessWidget {
  const AuthBackButton({super.key, this.onPressed});
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return BackButton(
      onPressed: onPressed ??
          () => context.read<AuthBloc>().add(
                const AuthEvent.stateSwitcher(pageState: AuthState.signIn()),
              ),
    );
  }
}
