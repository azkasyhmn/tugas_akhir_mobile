import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../services/favorit_service.dart';
import '../theme/app_theme.dart';
import '../widgets/komponen.dart';
import 'login_page.dart';
import 'main_shell.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _mulai();
  }

  Future<void> _mulai() async {
    await Future.delayed(const Duration(milliseconds: 1200));
    final sudahMasuk = await AuthService.pulihkanSesi();
    if (sudahMasuk) {
      await FavoritService.muat(AuthService.penggunaAktif!.email);
    }
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => sudahMasuk ? const MainShell() : const LoginPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.hijau,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            LogoPd(ukuran: 96, latar: Colors.white, warnaTeks: AppColors.hijau),
            SizedBox(height: 18),
            Text(
              'PasarDomba',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 6),
            Text(
              'Informasi Domba dalam Genggaman',
              style: TextStyle(color: Colors.white70),
            ),
            SizedBox(height: 28),
            CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
