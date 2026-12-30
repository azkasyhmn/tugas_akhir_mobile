import 'package:flutter/material.dart';

import '../app_theme.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  static const List<List<String>> _anggota = [
    ['Mochamad Rasya Arkana', 'NPM: 5520124083'],
    ['Farhan Rahmat Maulana Al-Malibari', 'NPM: 5520124075'],
    ['Syahman Azka', 'NPM: 5520124093'],
    ['Daffa Fadhil Azmi', 'NPM: 5520124073'],
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 8),
        const Center(
          child: CircleAvatar(
            radius: 44,
            backgroundColor: AppColors.hijau,
            child: Text('PD',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold)),
          ),
        ),
        const SizedBox(height: 12),
        const Center(
          child: Text('PasarDomba',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        ),
        const Center(
          child: Text('Informasi Domba dalam Genggaman',
              style: TextStyle(color: AppColors.abu)),
        ),
        const SizedBox(height: 20),
        const Text('Kelompok 6',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        const Text(
            'Pemrograman Perangkat Bergerak\nTeknik Informatika, Universitas Suryakancana',
            style: TextStyle(color: AppColors.abu)),
        const SizedBox(height: 16),
        for (final a in _anggota)
          Card(
            color: AppColors.hijauMuda,
            elevation: 0,
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              leading: const Icon(Icons.person, color: AppColors.hijau),
              title: Text(a[0]),
              subtitle: Text(a[1]),
            ),
          ),
      ],
    );
  }
}
