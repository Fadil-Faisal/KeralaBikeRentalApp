import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFFBA9149);
  static const Color primaryDark = Color(0xFF9A7B3A);
  static const Color secondary = Color(0xFF2C5530);
  static const Color accent = Color(0xFFE8D5B7);
  static const Color background = Color(0xFFF8F8F8);
  static const Color surface = Colors.white;
  static const Color error = Color(0xFFD32F2F);

  static LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient backgroundGradient = LinearGradient(
    colors: [background, Colors.white],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
