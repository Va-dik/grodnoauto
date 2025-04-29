import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:grodno_sto/src/core/components/constants/paths/logo/logo_path_constant.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SvgPicture.asset(
        LogoPathConstant.lineAppLogoColor,
      ),
    );
  }
}
