import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grodno_sto/src/core/components/style/buttons_style/elevation_button_style.dart';
import 'package:grodno_sto/src/core/components/style/buttons_style/outlined_button_style.dart';
import 'package:grodno_sto/src/core/components/style/text_field_style/text_field_style.dart';
import 'package:grodno_sto/src/core/components/style/text_style/text_style_theme.dart';
import 'package:grodno_sto/src/core/data/services/api_client/api_client.dart';
import 'package:grodno_sto/src/core/presentation/widgets/adaptive_layout/adaptive_layout.dart';
import 'package:grodno_sto/src/features/auth/data/datasources/local_datasource/user_jwt_token_storage_impl.dart';
import 'package:grodno_sto/src/features/auth/data/datasources/remote/auth_remote_datasource.dart';
import 'package:grodno_sto/src/features/auth/data/repositories/sms_auth_repository_impl.dart';
import 'package:grodno_sto/src/features/auth/presentation/bloc/sms_auth_bloc.dart';
import 'package:grodno_sto/src/features/auth/presentation/pages/auth_page/auth_page.dart';
import 'package:grodno_sto/src/features/notifications/push/push_notification_service.dart';
import 'package:grodno_sto/src/features/site_settings/data/datasources/remote/site_settings_remote_data_source.dart';
import 'package:grodno_sto/src/features/site_settings/data/repositories/site_settings_repository_impl.dart';
import 'package:grodno_sto/src/features/site_settings/presentation/bloc/site_settings_bloc.dart';

final GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Регистрируем обработчик до остальной инициализации, чтобы холодный
  // старт по push-уведомлению не опередил регистрацию.
  PushNotificationService.registerBackgroundHandler();
  unawaited(
    PushNotificationService.instance.initialize(navigatorKey: appNavigatorKey),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final apiClient = ApiClient();

    final baseTheme = ThemeData.light().copyWith(
      textTheme: TextStyleTheme.lightTextTheme,
      primaryTextTheme: TextStyleTheme.lightTextTheme,
      scaffoldBackgroundColor: const Color(0xFFFFFFFF),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFFFFFFFF),
        surfaceTintColor: Color(0xFFFFFFFF),
      ),
      inputDecorationTheme: TextFieldStyle.lightInputDecorationTheme,
      elevatedButtonTheme: ElevationButtonStyle.lightElevatedButtonTheme,
      outlinedButtonTheme: OutlinedButtonStyle.lightOutlinedButtonTheme,
    );

    return MultiBlocProvider(
      providers: [
        BlocProvider<SmsAuthBloc>(
          create: (_) => SmsAuthBloc(
            authRepository: SmsAuthRepositoryImpl(
              remoteDataSource: AuthRemoteDataSourceImpl(apiClient: apiClient),
              tokenStorage: UserJwtTokenStorageImpl(),
            ),
          )..add(const SmsAuthEvent.checkAuth()),
        ),
        BlocProvider<SiteSettingsBloc>(
          create: (_) => SiteSettingsBloc(
            repository: SiteSettingsRepositoryImpl(
              remoteDataSource: SiteSettingsRemoteDataSourceImpl(
                apiClient: apiClient,
              ),
            ),
          )..add(const SiteSettingsEvent.load()),
        ),
      ],
      child: MaterialApp(
        navigatorKey: appNavigatorKey,
        title: 'Гродно СТО',
        debugShowCheckedModeBanner: false,
        theme: baseTheme,
        // Builder расположен ниже MediaQuery и перестраивается при
        // изменении размеров окна. Поэтому масштаб текста корректен
        // и при повороте, и при split-screen.
        builder: (context, child) {
          final width = MediaQuery.sizeOf(context).width;
          final fontScale = AdaptiveLayout.textScaleFactorForWidth(width);

          final responsiveTheme = baseTheme.copyWith(
            textTheme: baseTheme.textTheme.apply(fontSizeFactor: fontScale),
            primaryTextTheme:
                baseTheme.primaryTextTheme.apply(fontSizeFactor: fontScale),
          );

          return Theme(
            data: responsiveTheme,
            child: child ?? const SizedBox.shrink(),
          );
        },
        home: const AuthPage(),
      ),
    );
  }
}
