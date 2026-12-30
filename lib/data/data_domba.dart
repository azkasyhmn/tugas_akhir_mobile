import '../models/berita.dart';
import '../models/harga_domba.dart';
import '../models/jenis_domba.dart';

const List<JenisDomba> kDaftarJenis = [
  JenisDomba(
    id: 1,
    nama: 'Domba Garut',
    singkat: 'Garut',
    asal: 'Jawa Barat',
    kategori: 'Lokal',
    deskripsi:
        'Domba Garut atau domba Priangan adalah domba lokal khas Jawa Barat yang dikembangkan untuk produksi daging dan juga dikenal sebagai domba ketangkasan.',
    asalDetail:
        'Berkembang di wilayah Priangan, terutama Kabupaten Garut, Jawa Barat. Jawa Barat tercatat sebagai provinsi dengan populasi domba tertinggi di Indonesia.',
    ciriFisik:
        'Pejantan bertanduk besar dan melengkung, telinga relatif kecil, ekor pendek, serta tubuh tegap dengan bulu yang cukup panjang.',
    kegunaan:
        'Dipelihara sebagai domba pedaging dan hewan kurban, serta diikutkan pada kontes dan seni ketangkasan domba.',
  ),
  JenisDomba(
    id: 2,
    nama: 'Domba Ekor Gemuk',
    singkat: 'E. Gemuk',
    asal: 'Jawa Timur dan Madura',
    kategori: 'Lokal',
    deskripsi:
        'Domba ekor gemuk adalah domba lokal yang menyimpan cadangan lemak pada pangkal ekornya sehingga ekornya terlihat besar dan lebar.',
    asalDetail:
        'Banyak dijumpai di Jawa Timur, Madura, dan Nusa Tenggara, serta dikenal mampu bertahan di daerah yang cenderung kering.',
    ciriFisik:
        'Ekor besar dan lebar yang berisi lemak, tubuh relatif besar, umumnya berbulu putih dan bertelinga kecil sampai sedang.',
    kegunaan:
        'Dimanfaatkan sebagai penghasil daging dan sebagai hewan kurban.',
  ),
  JenisDomba(
    id: 3,
    nama: 'Domba Ekor Tipis',
    singkat: 'E. Tipis',
    asal: 'Jawa dan Sumatera',
    kategori: 'Lokal',
    deskripsi:
        'Domba ekor tipis adalah domba lokal berukuran kecil dengan ekor kecil dan tipis yang banyak dipelihara peternak rakyat.',
    asalDetail:
        'Tersebar luas di Pulau Jawa dan sebagian Sumatera, umumnya dipelihara dalam skala rumah tangga.',
    ciriFisik:
        'Tubuh kecil, ekor tipis dan pendek, serta tahan terhadap kondisi lingkungan tropis.',
    kegunaan:
        'Dipelihara sebagai domba pedaging dan tabungan peternak rakyat, dan dapat menjadi pilihan hewan kurban dengan anggaran terbatas.',
  ),
  JenisDomba(
    id: 4,
    nama: 'Domba Texel',
    singkat: 'Texel',
    asal: 'Belanda (impor)',
    kategori: 'Impor',
    deskripsi:
        'Domba Texel adalah domba tipe pedaging dari Pulau Texel, Belanda, yang dikenal berotot dan berdaging tebal.',
    asalDetail:
        'Dikembangkan di Pulau Texel, Belanda, lalu diimpor ke berbagai negara termasuk Indonesia, antara lain untuk disilangkan dengan domba lokal.',
    ciriFisik:
        'Tubuh gempal dan berotot, kepala putih tanpa tanduk, serta bulu wol berwarna putih.',
    kegunaan:
        'Dimanfaatkan sebagai domba pedaging dan sebagai pejantan persilangan untuk meningkatkan bobot keturunan.',
  ),
  JenisDomba(
    id: 5,
    nama: 'Domba Dorper',
    singkat: 'Dorper',
    asal: 'Afrika Selatan (impor)',
    kategori: 'Impor',
    deskripsi:
        'Domba Dorper adalah domba pedaging dari Afrika Selatan hasil persilangan Dorset Horn dan Blackhead Persian.',
    asalDetail:
        'Dikembangkan di Afrika Selatan agar mampu bertahan pada kondisi lingkungan yang kering, lalu dibudidayakan di berbagai negara.',
    ciriFisik:
        'Tubuh besar dan padat, umumnya berkepala hitam dengan badan putih, serta berbulu pendek sehingga tidak perlu dicukur.',
    kegunaan:
        'Dibudidayakan sebagai domba pedaging dengan pertumbuhan cepat dan dipakai untuk persilangan.',
  ),
];

const List<HargaDomba> kDaftarHarga = [
  HargaDomba(kelas: 'Standar', bobot: '21–26 kg', harga: 2450000),
  HargaDomba(kelas: 'Medium', bobot: '27–29 kg', harga: 2900000),
  HargaDomba(kelas: 'Premium', bobot: '30–33 kg', harga: 3100000),
];

const List<Berita> kDaftarBerita = [
  Berita(
    id: 1,
    judul: 'Tips Memilih Domba Sehat untuk Kurban',
    kategori: 'Tips',
    ringkasan:
        'Kenali ciri fisik domba yang sehat sebelum membeli agar tidak salah pilih.',
    isi: [
      'Memilih domba sebaiknya dilakukan dengan memeriksa kondisi fisiknya secara langsung. Domba yang sehat terlihat aktif, berdiri tegap, dan tidak pincang saat berjalan. Matanya cerah dan bersih, hidungnya tidak berlendir, serta napasnya teratur.',
      'Perhatikan juga bulu dan kulitnya. Bulu yang bersih dan mengilap menandakan domba terawat, sedangkan kulit yang berkerak atau bulu yang rontok dapat menjadi tanda gangguan kesehatan. Domba dengan nafsu makan baik biasanya mau mengunyah pakan dengan lahap.',
      'Untuk hewan kurban, pastikan pula umur domba memenuhi ketentuan, umumnya sekitar satu tahun atau sudah berganti gigi susu. Cocokkan bobot dengan harga yang ditawarkan, dan jika ragu, mintalah pendapat peternak atau petugas kesehatan hewan setempat.',
    ],
  ),
  Berita(
    id: 2,
    judul: 'Cara Pemberian Pakan agar Domba Cepat Gemuk',
    kategori: 'Pakan',
    ringkasan:
        'Pakan hijauan dan konsentrat yang seimbang membantu pertumbuhan domba.',
    isi: [
      'Pakan utama domba adalah hijauan seperti rumput dan dedaunan. Hijauan sebaiknya diberikan dalam keadaan segar dan bersih, serta dalam jumlah yang cukup setiap hari.',
      'Untuk mempercepat penambahan bobot, hijauan dapat dilengkapi dengan pakan konsentrat seperti dedak atau ampas tahu. Pemberiannya perlu dilakukan bertahap agar sistem pencernaan domba dapat menyesuaikan.',
      'Jangan lupa menyediakan air minum bersih sepanjang hari dan memberi mineral tambahan bila diperlukan. Jadwal pemberian pakan yang teratur membantu domba tumbuh lebih baik dan tidak mudah stres.',
    ],
  ),
  Berita(
    id: 3,
    judul: 'Mengenal Perbedaan Jenis Domba Lokal',
    kategori: 'Pengetahuan',
    ringkasan:
        'Domba Garut, ekor gemuk, dan ekor tipis memiliki ciri yang berbeda.',
    isi: [
      'Indonesia memiliki beberapa jenis domba lokal yang umum dipelihara, antara lain domba Garut, domba ekor gemuk, dan domba ekor tipis. Ketiganya dapat dibedakan dari bentuk tubuh dan ekornya.',
      'Domba Garut dikenal dengan pejantan bertanduk besar dan sering dipakai untuk kontes. Domba ekor gemuk memiliki ekor lebar yang menyimpan lemak, sedangkan domba ekor tipis bertubuh lebih kecil dengan ekor tipis dan pendek.',
      'Memahami perbedaan jenis membantu calon pembeli menyesuaikan pilihan dengan kebutuhan dan anggaran. Rincian setiap jenis dapat dilihat pada menu Jenis Domba di halaman Beranda.',
    ],
  ),
  Berita(
    id: 4,
    judul: 'Perawatan Kandang saat Musim Hujan',
    kategori: 'Kandang',
    ringkasan:
        'Kandang yang kering dan berventilasi menjaga domba tetap sehat.',
    isi: [
      'Musim hujan membuat kandang lebih lembap sehingga domba lebih rentan terkena penyakit. Pastikan atap kandang tidak bocor dan lantai selalu dalam keadaan kering.',
      'Kandang panggung dengan lantai berlubang memudahkan kotoran jatuh ke bawah sehingga lantai tidak becek. Bersihkan kotoran secara rutin dan jaga sirkulasi udara tetap baik.',
      'Periksa kondisi domba setiap hari. Jika ada yang terlihat lesu, batuk, atau tidak mau makan, pisahkan dari domba lain dan konsultasikan dengan petugas kesehatan hewan.',
    ],
  ),
  Berita(
    id: 5,
    judul: 'Persiapan Peternak Menjelang Iduladha',
    kategori: 'Musiman',
    ringkasan:
        'Persiapan lebih awal membantu peternak melayani lonjakan permintaan.',
    isi: [
      'Permintaan domba biasanya meningkat menjelang Iduladha. Peternak perlu menyiapkan domba yang sudah memenuhi umur dan bobot jauh-jauh hari agar siap dijual.',
      'Catat bobot dan kondisi setiap ekor, lalu tentukan harga berdasarkan jenis dan kelas bobot. Informasi harga pasar dapat dijadikan pembanding agar harga yang ditawarkan wajar.',
      'Siapkan juga kandang penampungan yang bersih dan nyaman, serta pastikan domba mendapat pakan dan air yang cukup agar tetap sehat sampai ke tangan pembeli.',
    ],
  ),
];
