import 'package:flutter/material.dart';

abstract final class TextStyleTheme {
  static const String _fontFamily = 'WixMadeforDisplay';

  static const TextStyle _baseStyle = TextStyle(
    fontFamily: _fontFamily,
    color: _defaultColor,
  );

  static const _defaultColor = Colors.black;
  static const _defaultColorWithOpacity = Color.fromRGBO(0, 0, 0, 0.5);

  static const double _displayLargeSize = 55;
  static const double _displayMediumSize = 45;
  static const double _displaySmallSize = 35;
  static const double _headline1Size = 25.0;
  static const double _headline2Size = 22.0;
  static const double _headline3Size = 18.0;
  static const double _titleSize = 16.0;
  static const double _bodyLargeSize = 15.0;
  static const double _bodySize = 14.0;
  static const double _labelSize = 12.0;

  static final TextTheme lightTextTheme = TextTheme(
    displayLarge: _baseStyle.copyWith(
      fontSize: _displayLargeSize,
      fontWeight: FontWeight.w800,
    ),
    displayMedium: _baseStyle.copyWith(
      fontSize: _displayMediumSize,
      fontWeight: FontWeight.w800,
    ),
    displaySmall: _baseStyle.copyWith(
      fontSize: _displaySmallSize,
      fontWeight: FontWeight.w700,
    ),
    headlineLarge: _baseStyle.copyWith(
      fontSize: _headline1Size,
      fontWeight: FontWeight.w700,
    ),
    headlineMedium: _baseStyle.copyWith(
      fontSize: _headline2Size,
      fontWeight: FontWeight.w600,
    ),
    headlineSmall: _baseStyle.copyWith(
      fontSize: _headline3Size,
      fontWeight: FontWeight.w600,
    ),
    titleLarge: _baseStyle.copyWith(
      fontSize: _titleSize,
      fontWeight: FontWeight.w600,
    ),
    titleMedium: _baseStyle.copyWith(
      fontSize: _titleSize,
      fontWeight: FontWeight.w500,
    ),
    titleSmall: _baseStyle.copyWith(
      fontSize: _titleSize,
      fontWeight: FontWeight.w400,
    ),
    bodyLarge: _baseStyle.copyWith(
      fontSize: _bodyLargeSize,
      fontWeight: FontWeight.w600,
    ),
    bodyMedium: _baseStyle.copyWith(
      fontSize: _bodySize,
      fontWeight: FontWeight.w500,
    ),
    bodySmall: _baseStyle.copyWith(
      fontSize: _bodySize,
      fontWeight: FontWeight.w400,
    ),
    labelLarge: _baseStyle.copyWith(
      fontSize: _labelSize,
      fontWeight: FontWeight.w600,
    ),
    labelMedium: _baseStyle.copyWith(
      fontSize: _labelSize,
      fontWeight: FontWeight.w500,
      color: _defaultColorWithOpacity,
    ),
    labelSmall: _baseStyle.copyWith(
      fontSize: _labelSize,
      fontWeight: FontWeight.w400,
      color: _defaultColorWithOpacity,
    ),
  );
}
