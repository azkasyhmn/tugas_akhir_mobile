import 'package:flutter/material.dart';

import '../models/berita.dart';
import '../models/harga_domba.dart';
import '../theme/app_theme.dart';
import '../utils/format.dart';

class FotoPlaceholder extends StatelessWidget {
  final double? lebar;
  final double tinggi;
  final double radius;
  final double ukuranIkon;

  const FotoPlaceholder({
    super.key,
    this.lebar,
    required this.tinggi,
    this.radius = 12,
    this.ukuranIkon = 28,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: lebar,
      height: tinggi,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.hijauFoto,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Icon(Icons.pets, size: ukuranIkon, color: AppColors.hijauIkon),
    );
  }
}

class FotoAsset extends StatelessWidget {
  final String path;
  final double? lebar;
  final double tinggi;
  final double radius;

  const FotoAsset({
    super.key,
    required this.path,
    this.lebar,
    required this.tinggi,
    this.radius = 12,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Image.asset(
        path,
        width: lebar,
        height: tinggi,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return FotoPlaceholder(
            lebar: lebar,
            tinggi: tinggi,
            radius: radius,
          );
        },
      ),
    );
  }
}

class LogoPd extends StatelessWidget {
  final double ukuran;
  final Color latar;
  final Color warnaTeks;

  const LogoPd({
    super.key,
    this.ukuran = 76,
    this.latar = AppColors.hijau,
    this.warnaTeks = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ukuran,
      height: ukuran,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: latar, shape: BoxShape.circle),
      child: Text(
        'PD',
        style: TextStyle(
          color: warnaTeks,
          fontSize: ukuran * 0.36,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class JudulBagian extends StatelessWidget {
  final String judul;
  final VoidCallback? onLihatSemua;

  const JudulBagian({super.key, required this.judul, this.onLihatSemua});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              judul,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.teks,
              ),
            ),
          ),
          if (onLihatSemua != null)
            GestureDetector(
              onTap: onLihatSemua,
              child: const Text(
                'Lihat semua',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: AppColors.hijau,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class BarisChip extends StatelessWidget {
  final List<String> pilihan;
  final String terpilih;
  final ValueChanged<String> onPilih;

  const BarisChip({
    super.key,
    required this.pilihan,
    required this.terpilih,
    required this.onPilih,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final p in pilihan)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(p),
                selected: p == terpilih,
                showCheckmark: false,
                shape: const StadiumBorder(),
                side: BorderSide.none,
                selectedColor: AppColors.hijau,
                backgroundColor: AppColors.hijauMuda,
                labelStyle: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: p == terpilih ? Colors.white : AppColors.teks,
                ),
                onSelected: (_) => onPilih(p),
              ),
            ),
        ],
      ),
    );
  }
}

class KartuTap extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;
  final Color warna;

  const KartuTap({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(10),
    this.margin = EdgeInsets.zero,
    this.warna = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: margin,
      child: Material(
        color: warna,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: AppColors.garis),
        ),
        child: InkWell(
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

class KartuHargaKecil extends StatelessWidget {
  final HargaDomba harga;

  const KartuHargaKecil({super.key, required this.harga});

  String get gambar {
    switch (harga.kelas.toLowerCase()) {
      case 'standar':
        return 'assets/images/harga/standar.jpg';
      case 'medium':
        return 'assets/images/harga/medium.jpg';
      case 'premium':
        return 'assets/images/harga/premium.jpg';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return KartuTap(
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FotoAsset(
            path: gambar,
            lebar: double.infinity,
            tinggi: 80,
            radius: 8,
          ),
          const SizedBox(height: 8),
          Text(
            '${harga.kelas} ${harga.bobot}',
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.abu,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            formatRupiah(harga.harga),
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: AppColors.hijau,
            ),
          ),
        ],
      ),
    );
  }
}

class KartuHargaBaris extends StatelessWidget {
  final HargaDomba harga;

  const KartuHargaBaris({super.key, required this.harga});

  @override
  Widget build(BuildContext context) {
    return KartuTap(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          FotoAsset(
                path: harga.kelas.toLowerCase() == 'standar'
                    ? 'assets/images/harga/standar.jpg'
                    : harga.kelas.toLowerCase() == 'medium'
                        ? 'assets/images/harga/medium.jpg'
                        : harga.kelas.toLowerCase() == 'premium'
                            ? 'assets/images/harga/premium.jpg'
                            : '',
                lebar: 64,
                tinggi: 64,
                radius: 8,
            ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Domba ${harga.kelas}',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Bobot ${harga.bobot}',
                  style: const TextStyle(fontSize: 12, color: AppColors.abu),
                ),
                const SizedBox(height: 6),
                Text(
                  formatRupiah(harga.harga),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.hijau,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ItemBerita extends StatelessWidget {
  final Berita berita;
  final VoidCallback onTap;

  const ItemBerita({
    super.key,
    required this.berita,
    required this.onTap,
  });

  String get gambar {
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
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return KartuTap(
      margin: const EdgeInsets.only(bottom: 10),
      onTap: onTap,
      child: Row(
        children: [
          FotoAsset(
            path: gambar,
            lebar: 72,
            tinggi: 58,
            radius: 8,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  berita.judul,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  berita.kategori,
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
    );
  }
}

InputDecoration inputDekor(String label, {Widget? suffix}) {
  const garis = OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(14)),
    borderSide: BorderSide(color: AppColors.garisInput, width: 1.5),
  );
  return InputDecoration(
    labelText: label,
    filled: true,
    fillColor: Colors.white,
    suffixIcon: suffix,
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
    border: garis,
    enabledBorder: garis,
    focusedBorder: const OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(14)),
      borderSide: BorderSide(color: AppColors.hijau, width: 2),
    ),
  );
}

void tampilPesan(BuildContext context, String teks) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(teks)));
}
