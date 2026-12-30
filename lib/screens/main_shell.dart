import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'beranda_page.dart';
import 'berita_page.dart';
import 'harga_page.dart';
import 'profil_page.dart';
import 'tentang_page.dart';

final ValueNotifier<int> tabAktif = ValueNotifier<int>(0);

class MainShell extends StatelessWidget {
  const MainShell({super.key});

  static const List<String> _judul = [
    'PasarDomba',
    'Tentang',
    'Harga Domba',
    'Berita Peternakan',
    'Profil',
  ];

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: tabAktif,
      builder: (context, indeks, _) {
        return Scaffold(
          appBar: AppBar(title: Text(_judul[indeks])),
          body: IndexedStack(
            index: indeks,
            children: const [
              BerandaPage(),
              TentangPage(),
              HargaPage(),
              BeritaPage(),
              ProfilPage(),
            ],
          ),
          bottomNavigationBar: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            currentIndex: indeks,
            onTap: (i) => tabAktif.value = i,
            backgroundColor: Colors.white,
            selectedItemColor: AppColors.hijau,
            unselectedItemColor: const Color(0xFF9A9A9A),
            selectedFontSize: 12,
            unselectedFontSize: 12,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home),
                label: 'Beranda',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.info_outline),
                activeIcon: Icon(Icons.info),
                label: 'Tentang',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.sell_outlined),
                activeIcon: Icon(Icons.sell),
                label: 'Harga',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.article_outlined),
                activeIcon: Icon(Icons.article),
                label: 'Berita',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                activeIcon: Icon(Icons.person),
                label: 'Profil',
              ),
            ],
          ),
        );
      },
    );
  }
}
