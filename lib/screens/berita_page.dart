import 'package:flutter/material.dart';

import '../data/data_domba.dart';
import '../theme/app_theme.dart';
import '../widgets/komponen.dart';
import 'berita_detail_page.dart';

class BeritaPage extends StatelessWidget {
  const BeritaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final utama = kDaftarBerita.first;
    final lainnya = kDaftarBerita.skip(1).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        GestureDetector(
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => BeritaDetailPage(berita: utama)),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Column(
              children: [
                FotoAsset(
                path: 'assets/images/berita/berita1.jpg',
                lebar: double.infinity,
                tinggi: 200,
                radius: 0,
                ),
                Container(
                  width: double.infinity,
                  color: AppColors.amber,
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        utama.judul,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.teks,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Berita utama',
                        style: TextStyle(fontSize: 12, color: AppColors.teks),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const JudulBagian(judul: 'Berita Terbaru'),
        for (final b in lainnya)
          ItemBerita(
            berita: b,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => BeritaDetailPage(berita: b)),
            ),
          ),
        const SizedBox(height: 6),
        const Text(
          'Artikel contoh untuk keperluan prototipe aplikasi.',
          style: TextStyle(fontSize: 12, color: AppColors.abu),
        ),
      ],
    );
  }
}
