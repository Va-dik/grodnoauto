import 'package:flutter/material.dart';
import 'package:grodno_sto/src/core/components/style/buttons_style/elevation_button_style.dart';
import 'package:grodno_sto/src/core/components/style/buttons_style/outlined_button_style.dart';
import 'package:grodno_sto/src/core/components/style/text_field_style/text_field_style.dart';
import 'package:grodno_sto/src/core/components/style/text_style/text_style_theme.dart';
import 'package:grodno_sto/src/features/auth/data/datasources/local_datasource/user_jwt_token_storage_impl.dart';
import 'package:grodno_sto/src/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:grodno_sto/src/features/auth/presentation/pages/auth_page/auth_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final authRepository = AuthRepositoryImpl();
  final token = await UserJwtTokenStorageImpl().getJwtToken();
  // UserJwtTokenStorageImpl().deleteJwtToken();
  // final user = await authRepository.getUserDataByToken();
  // print(token?.accessToken);
  // print('token has expired: ${token?.hasExpired}');
  // user.whenOrNull(success: (data) => print(data.lastName));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Гродно СТО',
      theme: Theme.of(context).copyWith(
        textTheme: TextStyleTheme.lightTextTheme,
        inputDecorationTheme: TextFieldStyle.lightInputDecorationTheme,
        elevatedButtonTheme: ElevationButtonStyle.lightElevatedButtonTheme,
        outlinedButtonTheme: OutlinedButtonStyle.lightOutlinedButtonTheme,
      ),
      home: const AuthPage(),
    );
  }
}
