import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../theme/app_theme.dart';
import '../widgets/komponen.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaC = TextEditingController();
  final _emailC = TextEditingController();
  final _sandiC = TextEditingController();
  final _ulangC = TextEditingController();
  bool _sembunyi = true;
  bool _memproses = false;

  @override
  void dispose() {
    _namaC.dispose();
    _emailC.dispose();
    _sandiC.dispose();
    _ulangC.dispose();
    super.dispose();
  }

  Future<void> _daftar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _memproses = true);
    final galat =
        await AuthService.daftar(_namaC.text, _emailC.text, _sandiC.text);
    if (!mounted) return;
    if (galat != null) {
      setState(() => _memproses = false);
      tampilPesan(context, galat);
      return;
    }
    tampilPesan(context, 'Akun berhasil dibuat, silakan masuk');
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Akun')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _namaC,
                textCapitalization: TextCapitalization.words,
                decoration: inputDekor('Nama lengkap'),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Nama wajib diisi'
                    : null,
              ),
              const SizedBox(height: 14),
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
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Kata sandi wajib diisi';
                  if (v.length < 6) return 'Minimal 6 karakter';
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _ulangC,
                obscureText: _sembunyi,
                decoration: inputDekor('Ulangi kata sandi'),
                validator: (v) =>
                    v != _sandiC.text ? 'Kata sandi tidak sama' : null,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _memproses ? null : _daftar,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.hijau,
                    foregroundColor: Colors.white,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                    ),
                  ),
                  child: const Text(
                    'Daftar',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
