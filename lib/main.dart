import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grodno_sto/src/core/components/style/buttons_style/elevation_button_style.dart';
import 'package:grodno_sto/src/core/components/style/buttons_style/outlined_button_style.dart';
import 'package:grodno_sto/src/core/components/style/text_field_style/text_field_style.dart';
import 'package:grodno_sto/src/core/components/style/text_style/text_style_theme.dart';
import 'package:grodno_sto/src/core/presentation/widgets/navigation_widget/navigation_widget.dart';
import 'package:grodno_sto/src/features/auth/presentation/pages/auth_page/auth_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown],
    );

    final bool isSmallScreen = MediaQuery.sizeOf(context).width < 400;

    return MaterialApp(
      title: 'Гродно СТО',
      theme: Theme.of(context).copyWith(
        textTheme: TextStyleTheme.lightTextTheme
            .apply(fontSizeFactor: isSmallScreen ? 0.8 : 1),
        inputDecorationTheme: TextFieldStyle.lightInputDecorationTheme,
        elevatedButtonTheme: ElevationButtonStyle.lightElevatedButtonTheme,
        outlinedButtonTheme: OutlinedButtonStyle.lightOutlinedButtonTheme,
      ),
      home: const AuthPage(),
    );
  }
}
