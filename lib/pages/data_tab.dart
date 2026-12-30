import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

import '../app_theme.dart';
import '../models/domba.dart';

class DataTab extends StatefulWidget {
  final Domba? terpilih;
  final Future<void> Function(Domba) onSimpan;
  final Future<void> Function(Domba) onUbah;
  final VoidCallback onHapus;
  final VoidCallback onLihat;
  final VoidCallback onCari;
  final VoidCallback onSegarkan;
  final VoidCallback onReset;
  final VoidCallback onUrutkan;
  final VoidCallback onInfo;

  const DataTab({
    super.key,
    required this.terpilih,
    required this.onSimpan,
    required this.onUbah,
    required this.onHapus,
    required this.onLihat,
    required this.onCari,
    required this.onSegarkan,
    required this.onReset,
    required this.onUrutkan,
    required this.onInfo,
  });

  @override
  State<DataTab> createState() => _DataTabState();
}

class _Aksi {
  final String label;
  final IconData ikon;
  final Color warna;
  final VoidCallback onTap;
  _Aksi(this.label, this.ikon, this.warna, this.onTap);
}

class _DataTabState extends State<DataTab>
    with AutomaticKeepAliveClientMixin {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _namaC;
  late final TextEditingController _hargaC;
  String? _jenis;
  late String _kelas;
  String? _foto;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    final d = widget.terpilih;
    _namaC = TextEditingController(text: d?.nama ?? '');
    _hargaC = TextEditingController(text: d?.harga.toString() ?? '');
    _jenis = d?.jenis;
    _kelas = d?.kelas ?? kKelasBobot.keys.first;
    _foto = d?.foto;
  }

  @override
  void dispose() {
    _namaC.dispose();
    _hargaC.dispose();
    super.dispose();
  }

  InputDecoration _dekor(String label) {
    final garis = OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: AppColors.garis, width: 1.5),
    );
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: garis,
      enabledBorder: garis,
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.hijau, width: 2),
      ),
    );
  }

  Domba? _ambil({bool baru = false}) {
    if (!_formKey.currentState!.validate()) return null;
    if (_jenis == null) {
      tampilPesan(context, 'Pilih jenis domba terlebih dahulu');
      return null;
    }
    return Domba(
      id: baru ? null : widget.terpilih?.id,
      nama: _namaC.text.trim(),
      jenis: _jenis!,
      kelas: _kelas,
      harga: int.parse(_hargaC.text),
      foto: _foto,
    );
  }

  Future<void> _simpanPintar() async {
    final d = _ambil();
    if (d == null) return;
    if (widget.terpilih == null) {
      await widget.onSimpan(d);
    } else {
      await widget.onUbah(d);
    }
  }

  Future<void> _simpanBaru() async {
    final d = _ambil(baru: true);
    if (d == null) return;
    await widget.onSimpan(d);
  }

  Future<void> _ubah() async {
    if (widget.terpilih == null) {
      tampilPesan(context, 'Pilih data dari tab List Data terlebih dahulu');
      return;
    }
    final d = _ambil();
    if (d == null) return;
    await widget.onUbah(d);
  }

  Future<void> _pilihFoto() async {
    try {
      final hasil = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 600,
        imageQuality: 70,
      );
      if (hasil == null) return;
      final bytes = await hasil.readAsBytes();
      if (!mounted) return;
      if (bytes.length > 800000) {
        tampilPesan(context, 'Ukuran foto terlalu besar, pilih foto < 800 KB');
        return;
      }
      setState(() => _foto = base64Encode(bytes));
    } catch (e) {
      debugPrint('Gagal memilih foto: $e');
      if (!mounted) return;
      tampilPesan(context, 'Gagal memilih foto: $e');
    }
  }

  Widget _radio(String kunci) {
    final aktif = _kelas == kunci;
    return InkWell(
      onTap: () => setState(() => _kelas = kunci),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Icon(
              aktif ? Icons.radio_button_checked : Icons.radio_button_unchecked,
              color: AppColors.hijau,
            ),
            const SizedBox(width: 10),
            Text('$kunci (${kKelasBobot[kunci]})',
                style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }

  Widget _kotakFoto() {
    return InkWell(
      onTap: _pilihFoto,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        height: 110,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(width: 1.5),
        ),
        child: _foto == null
            ? const Center(
                child: Text('Foto (ketuk untuk memilih)',
                    style: TextStyle(fontSize: 15)),
              )
            : ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.memory(
                  base64Decode(_foto!),
                  fit: BoxFit.cover,
                  width: double.infinity,
                  errorBuilder: (c, e, s) => const Center(
                    child: Icon(Icons.broken_image),
                  ),
                ),
              ),
      ),
    );
  }

  Widget _tombolAksi(_Aksi a) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2),
        child: Column(
          children: [
            Tooltip(
              message: a.label,
              child: Material(
                color: a.warna,
                borderRadius: BorderRadius.circular(8),
                child: InkWell(
                  onTap: a.onTap,
                  borderRadius: BorderRadius.circular(8),
                  child: SizedBox(
                    height: 38,
                    width: double.infinity,
                    child: Icon(a.ikon, size: 18, color: Colors.white),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 3),
            Text(
              a.label,
              maxLines: 1,
              overflow: TextOverflow.clip,
              style: const TextStyle(fontSize: 9, color: AppColors.abu),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final mengubah = widget.terpilih != null;

    final aksi = <_Aksi>[
      // 4 ikon CRUD inti
      _Aksi('Simpan', Icons.save, AppColors.hijauTua, _simpanBaru),
      _Aksi('Lihat', Icons.visibility, AppColors.hijauTua, widget.onLihat),
      _Aksi('Ubah', Icons.edit, AppColors.hijauTua, _ubah),
      _Aksi('Hapus', Icons.delete, AppColors.hijauTua, widget.onHapus),
      // 5 ikon pendukung
      _Aksi('Cari', Icons.search, AppColors.hijau, widget.onCari),
      _Aksi('Muat', Icons.refresh, AppColors.hijau, widget.onSegarkan),
      _Aksi('Reset', Icons.restart_alt, AppColors.hijau, widget.onReset),
      _Aksi('Urut', Icons.sort_by_alpha, AppColors.hijau, widget.onUrutkan),
      _Aksi('Info', Icons.info_outline, AppColors.hijau, widget.onInfo),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (mengubah)
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.amberMuda,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text('Mode ubah: ${widget.terpilih!.nama}',
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            TextFormField(
              controller: _namaC,
              decoration: _dekor('Nama Domba'),
              textCapitalization: TextCapitalization.words,
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? 'Nama domba wajib diisi'
                  : null,
            ),
            const SizedBox(height: 12),
            InputDecorator(
              decoration: _dekor('Jenis'),
              isEmpty: _jenis == null,
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _jenis,
                  isExpanded: true,
                  isDense: true,
                  items: kJenisDomba
                      .map((j) => DropdownMenuItem(value: j, child: Text(j)))
                      .toList(),
                  onChanged: (v) => setState(() => _jenis = v),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _hargaC,
              decoration: _dekor('Harga (Rp)'),
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              validator: (v) =>
                  (v == null || v.isEmpty) ? 'Harga wajib diisi' : null,
            ),
            const SizedBox(height: 12),
            const Text('Kelas bobot',
                style: TextStyle(fontWeight: FontWeight.bold)),
            for (final k in kKelasBobot.keys) _radio(k),
            const SizedBox(height: 12),
            _kotakFoto(),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _simpanPintar,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.hijau,
                  foregroundColor: Colors.white,
                  shape: const StadiumBorder(),
                ),
                child: Text(mengubah ? 'Perbarui' : 'Simpan',
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: aksi.map(_tombolAksi).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
