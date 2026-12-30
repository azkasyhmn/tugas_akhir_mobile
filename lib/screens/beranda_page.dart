import 'package:flutter/material.dart';

import '../data/data_domba.dart';
import '../models/jenis_domba.dart';
import '../theme/app_theme.dart';
import '../widgets/komponen.dart';
import 'berita_detail_page.dart';
import 'jenis_detail_page.dart';
import 'jenis_list_page.dart';
import 'main_shell.dart';
import 'pencarian_page.dart';


class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final jenisPilihan = kDaftarJenis.take(4).toList();
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        GestureDetector(
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const PencarianPage()),
          ),
          child: Container(
            height: 46,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.garisInput, width: 1.5),
            ),
            child: const Row(
              children: [
                Icon(Icons.search, color: AppColors.abu),
                SizedBox(width: 10),
                Text(
                  'Cari jenis domba atau berita...',
                  style: TextStyle(color: AppColors.abu),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.amber,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Harga Domba Hari Ini',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.teks,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Lihat rentang harga per bobot',
                style: TextStyle(fontSize: 13, color: AppColors.teks),
              ),
              const SizedBox(height: 14),
              ElevatedButton(
                onPressed: () => tabAktif.value = 2,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: AppColors.hijau,
                  shape: const StadiumBorder(),
                ),
                child: const Text(
                  'Lihat harga',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
        JudulBagian(
          judul: 'Jenis Domba',
          onLihatSemua: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const JenisListPage()),
          ),
        ),
        Row(
          children: [
            for (final j in jenisPilihan) Expanded(child: _ItemJenis(jenis: j)),
          ],
        ),
        JudulBagian(
          judul: 'Harga Terbaru',
          onLihatSemua: () => tabAktif.value = 2,
        ),
        Row(
          children: [
            Expanded(child: KartuHargaKecil(harga: kDaftarHarga.first)),
            const SizedBox(width: 12),
            Expanded(child: KartuHargaKecil(harga: kDaftarHarga.last)),
          ],
        ),
        JudulBagian(
          judul: 'Berita Peternakan',
          onLihatSemua: () => tabAktif.value = 3,
        ),
        for (final b in kDaftarBerita.take(2))
          ItemBerita(
            berita: b,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => BeritaDetailPage(berita: b)),
            ),
          ),
      ],
    );
  }
}

String _gambarJenis(String nama) {
  switch (nama.trim().toLowerCase()) {
    case 'garut':
      return 'assets/images/jenis/garut.jpg';

    case 'e. gemuk':
    case 'ekor gemuk':
      return 'assets/images/jenis/ekor_gemuk.jpg';

    case 'e. tipis':
    case 'ekor tipis':
      return 'assets/images/jenis/ekor_tipis.jpg';

    case 'texel':
      return 'assets/images/jenis/texel.jpg';

    case 'dorper':
      return 'assets/images/jenis/dorper.jpg';

    default:
      return 'assets/images/jenis/garut.jpg';
  }
}

class _ItemJenis extends StatelessWidget {
  final JenisDomba jenis;

  const _ItemJenis({required this.jenis});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => JenisDetailPage(jenis: jenis)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Column(
          children: [
            CircleAvatar(
                radius: 28,
                backgroundColor: AppColors.hijauMuda,
                child: ClipOval(
                    child: Image.asset(
                    _gambarJenis(jenis.singkat),
                    width: 56,
                    height: 56,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.pets, color: AppColors.hijau);
                    },
                    ),
                ),
            ),
            const SizedBox(height: 6),
            Text(
              jenis.singkat,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

