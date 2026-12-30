import 'package:flutter/material.dart';

import 'screens/splash_page.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const PasarDombaApp());
}

class PasarDombaApp extends StatelessWidget {
  const PasarDombaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PasarDomba',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: const SplashPage(),
    );
  }
}
