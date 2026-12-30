import 'package:flutter/material.dart';

import '../data/data_domba.dart';
import '../services/auth_service.dart';
import '../services/favorit_service.dart';
import '../theme/app_theme.dart';
import '../widgets/komponen.dart';
import 'jenis_detail_page.dart';
import 'login_page.dart';
import 'main_shell.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  Future<void> _keluar(BuildContext context) async {
    final navigator = Navigator.of(context);
    final yakin = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Keluar dari akun?'),
        content: const Text('Anda perlu masuk kembali untuk memakai aplikasi.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Keluar'),
          ),
        ],
      ),
    );
    if (yakin != true) return;
    await AuthService.keluar();
    FavoritService.kosongkan();
    tabAktif.value = 0;
    navigator.pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final pengguna = AuthService.penggunaAktif;
    final nama = pengguna?.nama ?? '-';
    final email = pengguna?.email ?? '-';
    final inisial = nama.isNotEmpty && nama != '-' ? nama[0].toUpperCase() : '?';

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Center(
          child: CircleAvatar(
            radius: 42,
            backgroundColor: AppColors.hijau,
            child: Text(
              inisial,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Center(
          child: Text(
            nama,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        Center(
          child: Text(email, style: const TextStyle(color: AppColors.abu)),
        ),
        const JudulBagian(judul: 'Jenis Favorit'),
        ValueListenableBuilder<Set<int>>(
          valueListenable: FavoritService.favorit,
          builder: (context, favorit, _) {
            final daftar =
                kDaftarJenis.where((j) => favorit.contains(j.id)).toList();
            if (daftar.isEmpty) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'Belum ada jenis domba favorit.',
                  style: TextStyle(color: AppColors.abu),
                ),
              );
            }
            return Column(
              children: [
                for (final j in daftar)
                  KartuTap(
                    margin: const EdgeInsets.only(bottom: 10),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => JenisDetailPage(jenis: j),
                      ),
                    ),
                    child: Row(
                      children: [
                        const FotoPlaceholder(lebar: 48, tinggi: 48, radius: 8),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            j.nama,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        const Icon(Icons.favorite, color: AppColors.amber),
                      ],
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 24),
        SizedBox(
          height: 48,
          child: OutlinedButton.icon(
            onPressed: () => _keluar(context),
            icon: const Icon(Icons.logout),
            label: const Text(
              'Keluar',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.hijau,
              side: const BorderSide(color: AppColors.hijau, width: 1.5),
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
