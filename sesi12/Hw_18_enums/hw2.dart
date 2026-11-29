enum Golongan {
  satu(nominal: 500000, keterangan: 'Subsidi penuh'),
  dua(nominal: 1500000, keterangan: 'Subsidi sebagian'),
  tiga(nominal: 2500000, keterangan: 'Reguler'),
  empat(nominal: 4000000, keterangan: 'Mandiri');

  final int nominal;
  final String keterangan;

  const Golongan({required this.nominal, required this.keterangan});

  int cicilan(int kali) => nominal ~/ kali;

  bool get bersubsidi => index < 2;
}

void main() {
  for (var g in Golongan.values) {
    String tambahan = g.bersubsidi ? ' - subsidi' : '';
    print('${g.name}: ${g.nominal} (${g.keterangan})$tambahan');
  }

  print('Cicilan golongan tiga 4x: ${Golongan.tiga.cicilan(4)}');
}