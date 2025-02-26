import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:grodno_sto/src/core/components/constants/paths/logo/logo_path_constant.dart';
import 'package:grodno_sto/src/core/components/style/padding/content_padding.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: paddingContent,
      child: SvgPicture.asset(
        LogoPathConstant.lineAppLogoColor,
      ),
    );
  }
}
