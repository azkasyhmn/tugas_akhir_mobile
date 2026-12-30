import 'package:flutter/material.dart';

import '../data/data_domba.dart';
import '../models/jenis_domba.dart';
import '../services/favorit_service.dart';
import '../theme/app_theme.dart';
import '../utils/format.dart';
import '../widgets/komponen.dart';
import 'main_shell.dart';

class JenisDetailPage extends StatefulWidget {
  final JenisDomba jenis;

  const JenisDetailPage({super.key, required this.jenis});

  @override
  State<JenisDetailPage> createState() => _JenisDetailPageState();
}

class _JenisDetailPageState extends State<JenisDetailPage> {
  String _tab = 'Asal';

  Future<void> _ubahFavorit(bool sudahFavorit) async {
    await FavoritService.toggle(widget.jenis.id);
    if (!mounted) return;
    tampilPesan(
      context,
      sudahFavorit
          ? 'Dihapus dari favorit'
          : '${widget.jenis.nama} ditambahkan ke favorit',
    );
  }

  String get _isiTab {
    switch (_tab) {
      case 'Ciri fisik':
        return widget.jenis.ciriFisik;
      case 'Kegunaan':
        return widget.jenis.kegunaan;
      default:
        return widget.jenis.asalDetail;
    }
  }

  String get _gambarJenis {
  switch (widget.jenis.singkat.toLowerCase()) {
    case 'garut':
      return 'assets/images/jenis/garut.jpg';
    case 'e. gemuk':
      return 'assets/images/jenis/ekor_gemuk.jpg';
    case 'e. tipis':
      return 'assets/images/jenis/ekor_tipis.jpg';
    case 'texel':
      return 'assets/images/jenis/texel.jpg';
    case 'dorper':
      return 'assets/images/jenis/dorper.jpg';
    default:
      return 'assets/images/jenis/garut.jpg';
  }
}

  @override
  Widget build(BuildContext context) {
    final jenis = widget.jenis;
    final termurah = kDaftarHarga.first.harga;
    final termahal = kDaftarHarga.last.harga;

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Jenis')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          FotoAsset(
            path: _gambarJenis,
            lebar: double.infinity,
            tinggi: 220,
            radius: 16,
        ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Text(
                  jenis.nama,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              ValueListenableBuilder<Set<int>>(
                valueListenable: FavoritService.favorit,
                builder: (context, favorit, _) {
                  final aktif = favorit.contains(jenis.id);
                  return ElevatedButton.icon(
                    onPressed: () => _ubahFavorit(aktif),
                    icon: Icon(
                      aktif ? Icons.favorite : Icons.favorite_border,
                      size: 18,
                    ),
                    label: const Text('Favorit'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          aktif ? AppColors.amber : AppColors.hijauMuda,
                      foregroundColor: AppColors.teks,
                      shape: const StadiumBorder(),
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 14),
          BarisChip(
            pilihan: const ['Asal', 'Ciri fisik', 'Kegunaan'],
            terpilih: _tab,
            onPilih: (p) => setState(() => _tab = p),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.hijauMuda,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(_isiTab, style: const TextStyle(height: 1.45)),
          ),
          const JudulBagian(judul: 'Deskripsi'),
          Text(jenis.deskripsi, style: const TextStyle(height: 1.5)),
          const JudulBagian(judul: 'Kisaran harga'),
          KartuTap(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Standar - Premium',
                  style: TextStyle(fontSize: 12, color: AppColors.abu),
                ),
                const SizedBox(height: 4),
                Text(
                  '${formatRupiah(termurah)} - ${formatRupiah(termahal)}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.hijau,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: () {
                tabAktif.value = 2;
                Navigator.of(context).popUntil((r) => r.isFirst);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.hijau,
                foregroundColor: Colors.white,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
              ),
              child: const Text(
                'Lihat harga lengkap',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
