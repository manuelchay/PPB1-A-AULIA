// Enhanced Enum untuk Golongan Biaya Kuliah
enum GolonganUkt {
  golongan1(500000, 'Keringanan Penuh', true),
  golongan2(1500000, 'Subsidi Sebagian', true),
  golongan3(2500000, 'Reguler', false),
  golongan4(4000000, 'Mandiri', false);

  final int nominal;
  final String keterangan;
  final bool bersubsidi;

  const GolonganUkt(this.nominal, this.keterangan, this.bersubsidi);

  // Method menghitung estimasi cicilan bulanan
  int cicilan(int kali) => nominal ~/ kali;

  void tampilkan() {
    String sub = bersubsidi ? ' [Subsidi Pemerintah]' : '';
    print('${name.toUpperCase()}: Rp $nominal ($keterangan)$sub');
  }
}

void main() {
  // Menampilkan seluruh opsi golongan UKT
  for (var ukt in GolonganUkt.values) {
    ukt.tampilkan();
  }

  // Simulasi cicilan 4 kali untuk Golongan 3
  print('Cicilan Golongan 3 (4x): Rp ${GolonganUkt.golongan3.cicilan(4)}/bulan');
}
