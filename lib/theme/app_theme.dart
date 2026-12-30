import 'package:flutter/material.dart';

class AppColors {
  static const Color hijau = Color(0xFF2F6B3F);
  static const Color hijauTua = Color(0xFF1F4D2C);
  static const Color hijauMuda = Color(0xFFE3EFE5);
  static const Color hijauFoto = Color(0xFFCFE2D3);
  static const Color hijauIkon = Color(0xFF5E8F69);
  static const Color amber = Color(0xFFE8A33D);
  static const Color amberMuda = Color(0xFFFCEBCB);
  static const Color krem = Color(0xFFFBF7EF);
  static const Color teks = Color(0xFF2B2B2B);
  static const Color abu = Color(0xFF6B7280);
  static const Color garis = Color(0xFFE0E0E0);
  static const Color garisInput = Color(0xFFB8C9BC);
}

ThemeData buildTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.hijau),
    scaffoldBackgroundColor: AppColors.krem,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.hijau,
      foregroundColor: Colors.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}
