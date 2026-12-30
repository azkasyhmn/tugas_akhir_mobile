import 'package:flutter/material.dart';

import '../data/data_domba.dart';
import '../models/jenis_domba.dart';
import '../services/favorit_service.dart';
import '../theme/app_theme.dart';
import '../widgets/komponen.dart';
import 'jenis_detail_page.dart';

class JenisListPage extends StatefulWidget {
  const JenisListPage({super.key});

  @override
  State<JenisListPage> createState() => _JenisListPageState();
}

class _JenisListPageState extends State<JenisListPage> {
  String _kategori = 'Semua';
  String _kata = '';

  @override
  Widget build(BuildContext context) {
    final daftar = kDaftarJenis.where((j) {
      final cocokKategori = _kategori == 'Semua' || j.kategori == _kategori;
      final cocokKata = _kata.isEmpty ||
          j.nama.toLowerCase().contains(_kata) ||
          j.asal.toLowerCase().contains(_kata);
      return cocokKategori && cocokKata;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Jenis Domba')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: TextField(
              onChanged: (v) => setState(() => _kata = v.trim().toLowerCase()),
              decoration: const InputDecoration(
                hintText: 'Cari jenis domba...',
                prefixIcon: Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding: EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(24)),
                  borderSide:
                      BorderSide(color: AppColors.garisInput, width: 1.5),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(24)),
                  borderSide:
                      BorderSide(color: AppColors.garisInput, width: 1.5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(24)),
                  borderSide: BorderSide(color: AppColors.hijau, width: 2),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: BarisChip(
              pilihan: const ['Semua', 'Lokal', 'Impor'],
              terpilih: _kategori,
              onPilih: (p) => setState(() => _kategori = p),
            ),
          ),
          Expanded(
            child: daftar.isEmpty
                ? const Center(
                    child: Text(
                      'Jenis domba tidak ditemukan',
                      style: TextStyle(color: AppColors.abu),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    itemCount: daftar.length,
                    itemBuilder: (context, i) => _KartuJenis(jenis: daftar[i]),
                  ),
          ),
        ],
      ),
    );
  }
}

class _KartuJenis extends StatelessWidget {
  final JenisDomba jenis;

  const _KartuJenis({required this.jenis});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Set<int>>(
      valueListenable: FavoritService.favorit,
      builder: (context, favorit, _) {
        return KartuTap(
          margin: const EdgeInsets.only(bottom: 12),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => JenisDetailPage(jenis: jenis)),
          ),
          child: Row(
            children: [
              const FotoPlaceholder(lebar: 76, tinggi: 72),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      jenis.nama,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Asal: ${jenis.asal}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.abu,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Lihat detail  >',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppColors.hijau,
                      ),
                    ),
                  ],
                ),
              ),
              if (favorit.contains(jenis.id))
                const Icon(Icons.favorite, color: AppColors.amber),
            ],
          ),
        );
      },
    );
  }
}
