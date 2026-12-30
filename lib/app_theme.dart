import 'package:flutter/material.dart';

const String kJudulApp = 'Kelompok 6 IF - C – PasarDomba';

class AppColors {
  static const Color hijau = Color(0xFF2F6B3F);
  static const Color hijauTua = Color(0xFF1F4D2C);
  static const Color hijauMuda = Color(0xFFE3EFE5);
  static const Color amber = Color(0xFFE8A33D);
  static const Color amberMuda = Color(0xFFFCEBCB);
  static const Color garis = Color(0xFFB8C9BC);
  static const Color abu = Color(0xFF6B7280);
}

void tampilPesan(BuildContext context, String teks) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(teks)));
}
