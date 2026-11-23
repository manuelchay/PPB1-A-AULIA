class Rapor {
  final String nama;
  final Map<String, int> _nilai = {};

  Rapor(this.nama);

  int? operator [](String matkul) => _nilai[matkul];

  void operator []=(String matkul, int nilai) {
    if (nilai >= 0 && nilai <= 100) {
      _nilai[matkul] = nilai;
    } else {
      print('Nilai $matkul tidak valid!');
    }
  }

  double get rataRata {
    if (_nilai.isEmpty) return 0.0;
    int total = _nilai.values.fold(0, (sum, val) => sum + val);
    return total / _nilai.length;
  }
}

void main() {
  var rapor = Rapor('Oline Manuel');
  rapor['PPB 1'] = 88;
  rapor['JTL 1'] = 76;
  rapor['Technopreneur'] = 120; // Tidak valid

  print('PPB 1: ${rapor['PPB 1']}');
  print('Technopreneur: ${rapor['Technopreneur']}');
  print('Rata-rata: ${rapor.rataRata}');
}