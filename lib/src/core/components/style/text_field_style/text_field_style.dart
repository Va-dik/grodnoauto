import 'package:flutter/material.dart';

abstract final class TextFieldStyle {
  static InputDecorationTheme lightInputDecorationTheme = InputDecorationTheme(
    errorMaxLines: 3,
    prefixIconColor: const Color(0xFF4F4F4F),
    suffixIconColor: const Color(0xFF4F4F4F),
    labelStyle: const TextStyle().copyWith(fontSize: 14, color: Colors.black),
    hintStyle: const TextStyle().copyWith(fontSize: 14, color: Colors.black),
    errorStyle: const TextStyle().copyWith(fontStyle: FontStyle.normal),
    floatingLabelStyle:
        const TextStyle().copyWith(color: Colors.black.withValues(alpha: 0.8)),

    border: const OutlineInputBorder().copyWith(
      borderRadius: const BorderRadius.all(Radius.circular(12)),
      borderSide: const BorderSide(width: 1, color: Color(0xFFE0E0E0)),
    ),
    enabledBorder: const OutlineInputBorder().copyWith(
      borderRadius: const BorderRadius.all(Radius.circular(12)),
      borderSide: const BorderSide(width: 1, color: Color(0xFFE0E0E0)),
    ),
    focusedBorder: const OutlineInputBorder().copyWith(
      borderRadius: const BorderRadius.all(Radius.circular(12)),
      borderSide: const BorderSide(width: 1, color: Color(0xFF272727)),
    ),
    errorBorder: const OutlineInputBorder().copyWith(
      borderRadius: const BorderRadius.all(Radius.circular(12)),
      borderSide: const BorderSide(width: 1, color: Color(0xFFF57C00)),
    ),
    focusedErrorBorder: const OutlineInputBorder().copyWith(
      borderRadius: const BorderRadius.all(Radius.circular(12)),
      borderSide: const BorderSide(width: 2, color: Color(0xFFF57C00)),
    ),
  );
}
