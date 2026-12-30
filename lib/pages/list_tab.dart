import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../models/domba.dart';

/// Tab "List Data": tabel No, Nama, Jenis, Harga. Ketuk baris untuk memilih data.
class ListTab extends StatelessWidget {
  final List<Domba> items;
  final int? terpilihId;
  final String cari;
  final VoidCallback onHapusCari;
  final ValueChanged<Domba> onPilih;

  const ListTab({
    super.key,
    required this.items,
    required this.terpilihId,
    required this.cari,
    required this.onHapusCari,
    required this.onPilih,
  });

  Widget _kepala(String teks) => Padding(
        padding: const EdgeInsets.all(10),
        child: Text(
          teks,
          style: const TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
        ),
      );

  Widget _sel(Domba d, String teks) => InkWell(
        onTap: () => onPilih(d),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Text(teks, style: const TextStyle(fontSize: 13)),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (cari.isNotEmpty)
          Align(
            alignment: Alignment.centerLeft,
            child: InputChip(
              label: Text('Cari: $cari'),
              onDeleted: onHapusCari,
            ),
          ),
        if (items.isEmpty)
          const Padding(
            padding: EdgeInsets.only(top: 48),
            child: Center(
              child: Text(
                'Belum ada data.\nTambahkan data pada tab Data.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.abu, fontSize: 15),
              ),
            ),
          )
        else ...[
          const Padding(
            padding: EdgeInsets.only(bottom: 8),
            child: Text(
              'Ketuk baris untuk mengubah atau menghapus data.',
              style: TextStyle(color: AppColors.abu, fontSize: 12),
            ),
          ),
          Table(
            border: TableBorder.all(color: AppColors.garis),
            columnWidths: const {
              0: FixedColumnWidth(44),
              1: FlexColumnWidth(2),
              2: FlexColumnWidth(1.6),
              3: FlexColumnWidth(1.8),
            },
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            children: [
              TableRow(
                decoration: const BoxDecoration(color: AppColors.hijauTua),
                children: [
                  _kepala('No'),
                  _kepala('Nama'),
                  _kepala('Jenis'),
                  _kepala('Harga'),
                ],
              ),
              for (var i = 0; i < items.length; i++)
                TableRow(
                  decoration: BoxDecoration(
                    color: items[i].id == terpilihId
                        ? AppColors.amberMuda
                        : (i.isOdd ? AppColors.hijauMuda : Colors.white),
                  ),
                  children: [
                    _sel(items[i], '${i + 1}'),
                    _sel(items[i], items[i].nama),
                    _sel(items[i], items[i].jenis.replaceFirst('Domba ', '')),
                    _sel(items[i], formatRupiah(items[i].harga)),
                  ],
                ),
            ],
          ),
        ],
      ],
    );
  }
}
