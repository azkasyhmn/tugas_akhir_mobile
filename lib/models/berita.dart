class Berita {
  final int id;
  final String judul;
  final String kategori;
  final String ringkasan;
  final List<String> isi;

  const Berita({
    required this.id,
    required this.judul,
    required this.kategori,
    required this.ringkasan,
    required this.isi,
  });
}
