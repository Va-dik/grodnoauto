import 'package:flutter/material.dart';

abstract final class TextStyleTheme {
  static const String _fontFamily = 'WixMadeforDisplay';

  static const TextStyle _baseStyle = TextStyle(
    fontFamily: _fontFamily,
    color: _defaultColor,
  );

  static const _defaultColor = Colors.black;
  static const _defaultColorWithOpacity = Color.fromRGBO(0, 0, 0, 0.5);

  // Text sizes
  static const double _headline1Size = 32.0;
  static const double _headline2Size = 24.0;
  static const double _headline3Size = 18.0;
  static const double _titleSize = 16.0;
  static const double _bodyLargeSize = 15.0;
  static const double _bodySize = 14.0;
  static const double _labelSize = 12.0;

  static final TextTheme lightTextTheme = TextTheme(
    headlineLarge: _baseStyle.copyWith(
      fontSize: _headline1Size,
      fontWeight: FontWeight.bold,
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
      fontWeight: FontWeight.w500,
    ),
    bodyMedium: _baseStyle.copyWith(
      fontSize: _bodySize,
      fontWeight: FontWeight.normal,
    ),
    bodySmall: _baseStyle.copyWith(
      fontSize: _bodySize,
      fontWeight: FontWeight.w500,
    ),
    labelLarge: _baseStyle.copyWith(
      fontSize: _labelSize,
      fontWeight: FontWeight.normal,
    ),
    labelMedium: _baseStyle.copyWith(
      fontSize: _labelSize,
      fontWeight: FontWeight.normal,
      color: _defaultColorWithOpacity,
    ),
    labelSmall: _baseStyle.copyWith(
      fontSize: _labelSize,
      fontWeight: FontWeight.normal,
      color: _defaultColorWithOpacity,
    ),
  );
}
