
import 'package:flutter/material.dart';

import '../models/berita.dart';
import '../theme/app_theme.dart';
import '../widgets/komponen.dart';

class BeritaDetailPage extends StatelessWidget {
  final Berita berita;

  const BeritaDetailPage({super.key, required this.berita});

  String get _gambarBerita {
    switch (berita.id) {
      case 1:
        return 'assets/images/berita/berita1.jpg';
      case 2:
        return 'assets/images/berita/berita2.jpg';
      case 3:
        return 'assets/images/berita/berita3.jpg';
      case 4:
        return 'assets/images/berita/berita4.jpg';
      case 5:
        return 'assets/images/berita/berita5.jpg';
      default:
        return 'assets/images/berita/berita1.jpg';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Berita')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          FotoAsset(
            path: _gambarBerita,
            lebar: double.infinity,
            tinggi: 220,
            radius: 16,
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: AppColors.hijauMuda,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                berita.kategori,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.hijau,
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            berita.judul,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          for (final p in berita.isi)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                p,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.55,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
