import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Pengguna {
  final String nama;
  final String email;

  const Pengguna({required this.nama, required this.email});
}

class AuthService {
  static const String _kunciPengguna = 'daftar_pengguna';
  static const String _kunciSesi = 'sesi_email';

  static Pengguna? penggunaAktif;

  static String _hash(String email, String sandi) {
    return sha256.convert(utf8.encode('$email:$sandi')).toString();
  }

  static Future<Map<String, dynamic>> _bacaPengguna() async {
    final prefs = await SharedPreferences.getInstance();
    final teks = prefs.getString(_kunciPengguna);
    if (teks == null || teks.isEmpty) return {};
    return Map<String, dynamic>.from(jsonDecode(teks) as Map);
  }

  static Future<String?> daftar(String nama, String email, String sandi) async {
    final data = await _bacaPengguna();
    final kunci = email.trim().toLowerCase();
    if (data.containsKey(kunci)) return 'Email sudah terdaftar';
    data[kunci] = {'nama': nama.trim(), 'sandi': _hash(kunci, sandi)};
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kunciPengguna, jsonEncode(data));
    return null;
  }

  static Future<String?> masuk(String email, String sandi) async {
    final data = await _bacaPengguna();
    final kunci = email.trim().toLowerCase();
    final entri = data[kunci] as Map?;
    if (entri == null) return 'Email belum terdaftar';
    if (entri['sandi'] != _hash(kunci, sandi)) return 'Kata sandi salah';
    penggunaAktif = Pengguna(nama: entri['nama'] as String, email: kunci);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kunciSesi, kunci);
    return null;
  }

  static Future<bool> pulihkanSesi() async {
    final prefs = await SharedPreferences.getInstance();
    final kunci = prefs.getString(_kunciSesi);
    if (kunci == null) return false;
    final data = await _bacaPengguna();
    final entri = data[kunci] as Map?;
    if (entri == null) return false;
    penggunaAktif = Pengguna(nama: entri['nama'] as String, email: kunci);
    return true;
  }

  static Future<void> keluar() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kunciSesi);
    penggunaAktif = null;
  }
}
