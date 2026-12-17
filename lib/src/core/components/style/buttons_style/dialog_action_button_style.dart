import 'package:flutter/material.dart';

abstract final class DialogActionButtonStyle {
  static const Color cancelForegroundColor = Colors.black;

  static final primaryFilled = FilledButton.styleFrom(
    backgroundColor: Colors.black,
    foregroundColor: Colors.white,
    minimumSize: const Size(60, 30),
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
  );

  static final primaryElevated = ElevatedButton.styleFrom(
    backgroundColor: Colors.black,
    foregroundColor: Colors.white,
  );

  static final secondaryText = TextButton.styleFrom(
    foregroundColor: cancelForegroundColor,
    minimumSize: const Size(60, 30),
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
  );
}
