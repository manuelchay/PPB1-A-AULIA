abstract class Karyawan {
  final String nama;

  Karyawan(this.nama);

  String get jabatan;
  int hitungGaji();

  void cetakSlip() {
    print('$jabatan $nama: Rp ${hitungGaji()}');
  }
}

class Dosen extends Karyawan {
  final int jumlahSks;

  Dosen(super.nama, this.jumlahSks);

  @override
  String get jabatan => 'Dosen';

  @override
  int hitungGaji() => 3000000 + (jumlahSks * 150000);
}

class Staf extends Karyawan {
  final int uangLembur;

  Staf(super.nama, this.uangLembur);

  @override
  String get jabatan => 'Staf';

  @override
  int hitungGaji() => 2500000 + uangLembur;
}

void main() {
  List<Karyawan> daftarKaryawan = [
    Dosen('Namtan Tipnaree', 12),
    Staf('Film Rachanun', 500000),
  ];

  for (var karyawan in daftarKaryawan) {
    karyawan.cetakSlip();
  }
}