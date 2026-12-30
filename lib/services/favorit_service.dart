import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoritService {
  static final ValueNotifier<Set<int>> favorit = ValueNotifier<Set<int>>({});
  static String _email = '';

  static String get _kunci => 'favorit_$_email';

  static Future<void> muat(String email) async {
    _email = email;
    final prefs = await SharedPreferences.getInstance();
    final daftar = prefs.getStringList(_kunci) ?? <String>[];
    favorit.value = daftar.map(int.parse).toSet();
  }

  static Future<void> toggle(int id) async {
    final baru = Set<int>.from(favorit.value);
    if (!baru.remove(id)) baru.add(id);
    favorit.value = baru;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_kunci, baru.map((e) => e.toString()).toList());
  }

  static void kosongkan() {
    _email = '';
    favorit.value = <int>{};
  }
}
