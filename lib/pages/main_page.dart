import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../data/domba_db.dart';
import '../models/domba.dart';
import 'data_tab.dart';
import 'list_tab.dart';
import 'profile_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tab = TabController(length: 2, vsync: this);

  int _nav = 0; // 0 = Home, 1 = Profile
  List<Domba> _items = [];
  Domba? _terpilih;
  int _formVersion = 0;
  String _cari = '';
  bool _urutNama = false;

  @override
  void initState() {
    super.initState();
    _muat();
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  Future<void> _muat() async {
    try {
      final data =
          await DombaDb.instance.getAll(cari: _cari, urutNama: _urutNama);
      if (!mounted) return;
      setState(() => _items = data);
    } catch (e) {
      debugPrint('Gagal memuat data: $e');
      if (!mounted) return;
      tampilPesan(context, 'Gagal memuat data: $e');
    }
  }

  void _kosongkanForm() {
    setState(() {
      _terpilih = null;
      _formVersion++;
    });
  }

  Future<void> _simpan(Domba d) async {
    try {
      await DombaDb.instance.insert(d);
    } catch (e) {
      debugPrint('Gagal menyimpan: $e');
      if (!mounted) return;
      tampilPesan(context, 'Gagal menyimpan: $e');
      return;
    }
    if (!mounted) return;
    _kosongkanForm();
    await _muat();
    if (!mounted) return;
    tampilPesan(context, 'Data "${d.nama}" berhasil disimpan');
  }

  Future<void> _ubah(Domba d) async {
    try {
      await DombaDb.instance.update(d);
    } catch (e) {
      debugPrint('Gagal memperbarui: $e');
      if (!mounted) return;
      tampilPesan(context, 'Gagal memperbarui: $e');
      return;
    }
    if (!mounted) return;
    _kosongkanForm();
    await _muat();
    if (!mounted) return;
    tampilPesan(context, 'Data "${d.nama}" berhasil diperbarui');
  }

  Future<void> _hapus() async {
    final d = _terpilih;
    if (d == null || d.id == null) {
      tampilPesan(context, 'Pilih data dari tab List Data terlebih dahulu');
      return;
    }
    final yakin = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus data?'),
        content: Text('Data "${d.nama}" akan dihapus.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (yakin != true || !mounted) return;
    try {
      await DombaDb.instance.delete(d.id!);
    } catch (e) {
      debugPrint('Gagal menghapus: $e');
      if (!mounted) return;
      tampilPesan(context, 'Gagal menghapus: $e');
      return;
    }
    if (!mounted) return;
    _kosongkanForm();
    await _muat();
    if (!mounted) return;
    tampilPesan(context, 'Data "${d.nama}" dihapus');
  }

  void _lihat() => _tab.animateTo(1);

  void _pilih(Domba d) {
    setState(() {
      _terpilih = d;
      _formVersion++;
    });
    _tab.animateTo(0);
    tampilPesan(context, 'Data "${d.nama}" dipilih, silakan ubah atau hapus');
  }

  Future<void> _dialogCari() async {
    final c = TextEditingController(text: _cari);
    final kata = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cari domba'),
        content: TextField(
          controller: c,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Nama domba'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, c.text.trim()),
            child: const Text('Cari'),
          ),
        ],
      ),
    );
    if (kata == null || !mounted) return;
    setState(() => _cari = kata);
    await _muat();
    if (!mounted) return;
    _tab.animateTo(1);
  }

  Future<void> _segarkan() async {
    setState(() => _cari = '');
    await _muat();
    if (!mounted) return;
    tampilPesan(context, 'Data dimuat ulang');
  }

  Future<void> _urutkan() async {
    setState(() => _urutNama = !_urutNama);
    await _muat();
    if (!mounted) return;
    _tab.animateTo(1);
    tampilPesan(context, _urutNama ? 'Diurutkan nama A–Z' : 'Urutan awal');
  }

  void _info() {
    final baris = kKelasBobot.keys
        .map((k) => '$k: ${_items.where((e) => e.kelas == k).length} data')
        .join('\n');
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Info data'),
        content: Text('Total: ${_items.length} data\n$baris'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.hijau,
        foregroundColor: Colors.white,
        title: const Text(
          kJudulApp,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        bottom: _nav == 0
            ? TabBar(
                controller: _tab,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white70,
                indicatorColor: AppColors.amber,
                indicatorWeight: 4,
                tabs: const [Tab(text: 'Data'), Tab(text: 'List Data')],
              )
            : null,
      ),
      body: IndexedStack(
        index: _nav,
        children: [
          TabBarView(
            controller: _tab,
            children: [
              DataTab(
                key: ValueKey(_formVersion),
                terpilih: _terpilih,
                onSimpan: _simpan,
                onUbah: _ubah,
                onHapus: _hapus,
                onLihat: _lihat,
                onCari: _dialogCari,
                onSegarkan: _segarkan,
                onReset: _kosongkanForm,
                onUrutkan: _urutkan,
                onInfo: _info,
              ),
              ListTab(
                items: _items,
                terpilihId: _terpilih?.id,
                cari: _cari,
                onPilih: _pilih,
                onHapusCari: () {
                  setState(() => _cari = '');
                  _muat();
                },
              ),
            ],
          ),
          const ProfilePage(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _nav,
        onTap: (i) => setState(() => _nav = i),
        backgroundColor: AppColors.hijauTua,
        selectedItemColor: AppColors.amber,
        unselectedItemColor: Colors.white70,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
