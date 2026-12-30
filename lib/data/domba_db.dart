import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/domba.dart';

/// Penyimpanan data lokal berbasis shared_preferences (JSON).
/// Bisa dipakai di Android, iOS, dan web (Edge/Chrome).
/// Nama kelas dan fungsinya dipertahankan: insert, getAll, update, delete.
class DombaDb {
  DombaDb._();
  static final DombaDb instance = DombaDb._();

  static const String _kunci = 'data_domba';

  Future<List<Domba>> _bacaSemua() async {
    final prefs = await SharedPreferences.getInstance();
    final teks = prefs.getString(_kunci);
    if (teks == null || teks.isEmpty) return [];
    final daftar = jsonDecode(teks) as List<dynamic>;
    return daftar
        .map((e) => Domba.fromMap(Map<String, Object?>.from(e as Map)))
        .toList();
  }

  Future<void> _tulis(List<Domba> data) async {
    final prefs = await SharedPreferences.getInstance();
    final teks = jsonEncode(data.map((d) => d.toMap()).toList());
    await prefs.setString(_kunci, teks);
  }

  /// CREATE
  Future<int> insert(Domba d) async {
    final data = await _bacaSemua();
    final idBaru = data.isEmpty
        ? 1
        : data.map((e) => e.id ?? 0).reduce((a, b) => a > b ? a : b) + 1;
    data.add(Domba(
      id: idBaru,
      nama: d.nama,
      jenis: d.jenis,
      kelas: d.kelas,
      harga: d.harga,
      foto: d.foto,
    ));
    await _tulis(data);
    return idBaru;
  }

  /// READ (opsional: pencarian nama dan pengurutan A-Z)
  Future<List<Domba>> getAll({String cari = '', bool urutNama = false}) async {
    var data = await _bacaSemua();
    if (cari.isNotEmpty) {
      final kata = cari.toLowerCase();
      data = data.where((e) => e.nama.toLowerCase().contains(kata)).toList();
    }
    if (urutNama) {
      data.sort((a, b) => a.nama.toLowerCase().compareTo(b.nama.toLowerCase()));
    }
    return data;
  }

  /// UPDATE
  Future<int> update(Domba d) async {
    final data = await _bacaSemua();
    final i = data.indexWhere((e) => e.id == d.id);
    if (i < 0) return 0;
    data[i] = d;
    await _tulis(data);
    return 1;
  }

  /// DELETE
  Future<int> delete(int id) async {
    final data = await _bacaSemua();
    final sebelum = data.length;
    data.removeWhere((e) => e.id == id);
    await _tulis(data);
    return sebelum - data.length;
  }
}
