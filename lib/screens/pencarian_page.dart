import 'package:flutter/material.dart';

import '../data/data_domba.dart';
import '../models/berita.dart';
import '../models/jenis_domba.dart';
import '../theme/app_theme.dart';
import '../widgets/komponen.dart';
import 'berita_detail_page.dart';
import 'jenis_detail_page.dart';

class PencarianPage extends StatefulWidget {
  const PencarianPage({super.key});

  @override
  State<PencarianPage> createState() => _PencarianPageState();
}

class _PencarianPageState extends State<PencarianPage> {
  final _kontrol = TextEditingController();
  String _kata = '';

  @override
  void dispose() {
    _kontrol.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<JenisDomba> hasilJenis = _kata.isEmpty
        ? <JenisDomba>[]
        : kDaftarJenis
            .where((j) =>
                j.nama.toLowerCase().contains(_kata) ||
                j.asal.toLowerCase().contains(_kata) ||
                j.kategori.toLowerCase().contains(_kata))
            .toList();
    final List<Berita> hasilBerita = _kata.isEmpty
        ? <Berita>[]
        : kDaftarBerita
            .where((b) =>
                b.judul.toLowerCase().contains(_kata) ||
                b.ringkasan.toLowerCase().contains(_kata) ||
                b.kategori.toLowerCase().contains(_kata))
            .toList();

    Widget isi;
    if (_kata.isEmpty) {
      isi = const Center(
        child: Text(
          'Ketik kata kunci untuk mencari',
          style: TextStyle(color: AppColors.abu),
        ),
      );
    } else if (hasilJenis.isEmpty && hasilBerita.isEmpty) {
      isi = const Center(
        child: Text(
          'Data tidak ditemukan',
          style: TextStyle(color: AppColors.abu),
        ),
      );
    } else {
      isi = ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        children: [
          if (hasilJenis.isNotEmpty) const JudulBagian(judul: 'Jenis Domba'),
          for (final j in hasilJenis)
            KartuTap(
              margin: const EdgeInsets.only(bottom: 10),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => JenisDetailPage(jenis: j)),
              ),
              child: Row(
                children: [
                  const FotoPlaceholder(lebar: 48, tinggi: 48, radius: 8),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          j.nama,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          'Asal: ${j.asal}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.abu,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          if (hasilBerita.isNotEmpty) const JudulBagian(judul: 'Berita'),
          for (final b in hasilBerita)
            ItemBerita(
              berita: b,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => BeritaDetailPage(berita: b)),
              ),
            ),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: TextField(
          controller: _kontrol,
          autofocus: true,
          cursorColor: Colors.white,
          style: const TextStyle(color: Colors.white, fontSize: 16),
          decoration: const InputDecoration(
            hintText: 'Cari jenis domba atau berita...',
            hintStyle: TextStyle(color: Colors.white70),
            border: InputBorder.none,
          ),
          onChanged: (v) => setState(() => _kata = v.trim().toLowerCase()),
        ),
      ),
      body: isi,
    );
  }
}
