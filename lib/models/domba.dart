/// Pilihan jenis domba untuk dropdown.
const List<String> kJenisDomba = [
  'Domba Garut',
  'Domba Ekor Gemuk',
  'Domba Ekor Tipis',
  'Domba Texel',
  'Domba Dorper',
];

/// Kelas bobot untuk radio button (kunci = nilai yang disimpan, nilai = keterangan bobot).
const Map<String, String> kKelasBobot = {
  'Standar': '21–26 kg',
  'Medium': '27–29 kg',
  'Premium': '30–33 kg',
};

/// Mengubah angka menjadi format rupiah, misalnya 2450000 -> Rp2.450.000.
String formatRupiah(int angka) {
  final s = angka.toString();
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
    buf.write(s[i]);
  }
  return 'Rp$buf';
}

/// Model data satu ekor/jenis domba.
class Domba {
  final int? id;
  final String nama;
  final String jenis;
  final String kelas;
  final int harga;
  final String? foto;

  const Domba({
    this.id,
    required this.nama,
    required this.jenis,
    required this.kelas,
    required this.harga,
    this.foto,
  });

  Map<String, Object?> toMap() => {
        'id': id,
        'nama': nama,
        'jenis': jenis,
        'kelas': kelas,
        'harga': harga,
        'foto': foto,
      };

  factory Domba.fromMap(Map<String, Object?> m) => Domba(
        id: m['id'] as int?,
        nama: m['nama'] as String,
        jenis: m['jenis'] as String,
        kelas: m['kelas'] as String,
        harga: m['harga'] as int,
        foto: m['foto'] as String?,
      );
}
