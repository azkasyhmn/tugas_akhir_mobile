import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../services/favorit_service.dart';
import '../theme/app_theme.dart';
import '../widgets/komponen.dart';
import 'main_shell.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailC = TextEditingController();
  final _sandiC = TextEditingController();
  bool _sembunyi = true;
  bool _memproses = false;

  @override
  void dispose() {
    _emailC.dispose();
    _sandiC.dispose();
    super.dispose();
  }

  Future<void> _masuk() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _memproses = true);
    final galat = await AuthService.masuk(_emailC.text, _sandiC.text);
    if (galat != null) {
      if (!mounted) return;
      setState(() => _memproses = false);
      tampilPesan(context, galat);
      return;
    }
    await FavoritService.muat(AuthService.penggunaAktif!.email);
    tabAktif.value = 0;
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const MainShell()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const LogoPd(ukuran: 88),
                  const SizedBox(height: 14),
                  const Text(
                    'PasarDomba',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Informasi domba dalam genggaman',
                    style: TextStyle(color: AppColors.abu),
                  ),
                  const SizedBox(height: 30),
                  TextFormField(
                    controller: _emailC,
                    keyboardType: TextInputType.emailAddress,
                    decoration: inputDekor('Email'),
                    validator: (v) {
                      final teks = (v ?? '').trim();
                      if (teks.isEmpty) return 'Email wajib diisi';
                      if (!teks.contains('@')) return 'Format email tidak valid';
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _sandiC,
                    obscureText: _sembunyi,
                    decoration: inputDekor(
                      'Kata sandi',
                      suffix: IconButton(
                        icon: Icon(
                          _sembunyi ? Icons.visibility_off : Icons.visibility,
                        ),
                        onPressed: () => setState(() => _sembunyi = !_sembunyi),
                      ),
                    ),
                    validator: (v) => (v == null || v.isEmpty)
                        ? 'Kata sandi wajib diisi'
                        : null,
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _memproses ? null : _masuk,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.hijau,
                        foregroundColor: Colors.white,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(12)),
                        ),
                      ),
                      child: _memproses
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                color: Colors.white,
                              ),
                            )
                          : const Text(
                              'Masuk',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextButton(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const RegisterPage()),
                    ),
                    child: const Text(
                      'Belum punya akun? Daftar',
                      style: TextStyle(
                        color: AppColors.hijau,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
