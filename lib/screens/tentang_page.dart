import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/komponen.dart';

class TentangPage extends StatelessWidget {
  const TentangPage({super.key});

  static const List<List<Object>> _fitur = [
    [Icons.pets, 'Jenis domba', 'Daftar dan detail jenis domba beserta asal, ciri fisik, dan kegunaannya.'],
    [Icons.sell, 'Harga domba', 'Rentang harga domba berdasarkan kelas bobot.'],
    [Icons.article, 'Berita peternakan', 'Artikel seputar pemilihan, pakan, dan perawatan domba.'],
    [Icons.favorite, 'Favorit', 'Simpan jenis domba yang ingin dilihat kembali.'],
  ];

  static const List<String> _anggota = [
    'Mochamad Rasya Arkana',
    'Farhan Rahmat Maulana Al-Malibari',
    'Syahman Azka',
    'Daffa Fadhil Azmi',
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Center(child: LogoPd(ukuran: 84)),
        const SizedBox(height: 12),
        const Center(
          child: Text(
            'PasarDomba',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),
        const Center(
          child: Text(
            'Informasi Domba dalam Genggaman',
            style: TextStyle(color: AppColors.abu),
          ),
        ),
        const SizedBox(height: 4),
        const Center(
          child: Text('Versi 1.0.0', style: TextStyle(color: AppColors.abu)),
        ),
        const JudulBagian(judul: 'Tentang Aplikasi'),
        const Text(
          'PasarDomba adalah aplikasi mobile bertema pasar yang menyediakan informasi seputar domba, meliputi jenis domba, harga domba, dan berita peternakan domba. Aplikasi ini bersifat informasi dan tidak melayani transaksi jual beli.',
          style: TextStyle(height: 1.5),
        ),
        const JudulBagian(judul: 'Fitur Utama'),
        for (final f in _fitur)
          KartuTap(
            margin: const EdgeInsets.only(bottom: 10),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: AppColors.hijauMuda,
                  child: Icon(f[0] as IconData, color: AppColors.hijau, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        f[1] as String,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        f[2] as String,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.abu,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        const JudulBagian(judul: 'Catatan Data'),
        const Text(
          'Data harga bersumber dari katalog Baznas (Mei 2026) dan bersifat contoh. Artikel berita merupakan artikel contoh untuk keperluan prototipe.',
          style: TextStyle(height: 1.5),
        ),
        const JudulBagian(judul: 'Tim Pengembang'),
        const Text(
          'Kelompok 6 - Pemrograman Perangkat Bergerak\nTeknik Informatika, Universitas Suryakancana',
          style: TextStyle(color: AppColors.abu, height: 1.5),
        ),
        const SizedBox(height: 10),
        for (final a in _anggota)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              children: [
                const Icon(Icons.person, size: 18, color: AppColors.hijau),
                const SizedBox(width: 8),
                Expanded(child: Text(a)),
              ],
            ),
          ),
      ],
    );
  }
}
