import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grodno_sto/src/core/components/style/buttons_style/elevation_button_style.dart';
import 'package:grodno_sto/src/core/components/style/buttons_style/outlined_button_style.dart';
import 'package:grodno_sto/src/core/components/style/text_field_style/text_field_style.dart';
import 'package:grodno_sto/src/core/components/style/text_style/text_style_theme.dart';
import 'package:grodno_sto/src/features/auth/presentation/pages/auth_page/auth_page.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  double getCoefficient(BuildContext context) {
    switch (MediaQuery.of(context).size.width) {
      case < 400:
        return 0.8;
      case < 500:
        return 1;
      case < 600:
        return 1.1;
      case < 700:
        return 1.2;
      case < 800:
        return 1.3;
      case < 900:
        return 1.4;
      case < 1050:
        return 1.5;
      default:
        return 1.7;
    }
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown],
    );

    return MaterialApp(
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('ru', 'RU'), // Русский язык
        ],
        title: 'Гродно СТО',
        theme: Theme.of(context).copyWith(
          textTheme: TextStyleTheme.lightTextTheme
              .apply(fontSizeFactor: getCoefficient(context)),
          scaffoldBackgroundColor: const Color(0xFFFFFFFF),
          appBarTheme: Theme.of(context).appBarTheme.copyWith(
                backgroundColor: const Color(0xFFFFFFFF),
                surfaceTintColor: const Color(0xFFFFFFFF),
              ),
          inputDecorationTheme: TextFieldStyle.lightInputDecorationTheme,
          elevatedButtonTheme: ElevationButtonStyle.lightElevatedButtonTheme,
          outlinedButtonTheme: OutlinedButtonStyle.lightOutlinedButtonTheme,
        ),
        home: const AuthPage());
  }
}
