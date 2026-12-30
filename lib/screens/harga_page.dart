import 'package:flutter/material.dart';

import '../data/data_domba.dart';
import '../theme/app_theme.dart';
import '../widgets/komponen.dart';

class HargaPage extends StatefulWidget {
  const HargaPage({super.key});

  @override
  State<HargaPage> createState() => _HargaPageState();
}

class _HargaPageState extends State<HargaPage> {
  String _kelas = 'Semua';

  @override
  Widget build(BuildContext context) {
    final daftar = _kelas == 'Semua'
        ? kDaftarHarga
        : kDaftarHarga.where((h) => h.kelas == _kelas).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        BarisChip(
          pilihan: const ['Semua', 'Standar', 'Medium', 'Premium'],
          terpilih: _kelas,
          onPilih: (p) => setState(() => _kelas = p),
        ),
        const SizedBox(height: 14),
        for (final h in daftar) KartuHargaBaris(harga: h),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.hijauMuda,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Catatan', style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 4),
              Text(
                'Harga dipengaruhi jenis, bobot, kondisi hewan, dan lokasi penjual. Harga pada katalog Baznas sudah mencakup biaya penyembelihan dan distribusi, sehingga dapat berbeda dengan harga beli hewan hidup.',
                style: TextStyle(fontSize: 13, height: 1.45),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'Contoh data (katalog Baznas, Mei 2026)',
          style: TextStyle(fontSize: 12, color: AppColors.abu),
        ),
      ],
    );
  }
}
