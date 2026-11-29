// Superclass dasar
class Pahlawan {
  final String nama;
  int level;

  Pahlawan(this.nama, this.level);
}

// 1. Kemampuan Bertarung & Senjata (termasuk kapak taktis/hatchet)
mixin KemampuanBertarungSenjata {
  void bertarungDanSenjata(String senjata, String target, int damage) {
    print('  → Menembak presisi & menangkis $damage damage pada $target pakai $senjata!');
  }
}

// 2. Kelincahan dan Refleks
mixin KelincahanRefleks {
  void manuverRefleks(String rintangan) {
    print('  → Bemanuver akrobatik menghindari $rintangan dengan refleks cepat!');
  }
}

// 3. Daya Tahan Tubuh
mixin DayaTahanTubuh {
  void tahanAncaman(String ancaman) {
    print('  → Bertahan dari luka berat dan ancaman biologis ekstrem seperti $ancaman!');
  }
}

// 1. Kelincahan & Bela Diri Akrobatik
mixin KelincahanBelaDiriAkrobatik {
  void belaDiriAkrobatik(String jurus) {
    print('  → Melakukan salto, parkour, dan melancarkan $jurus!');
  }
}

// 2. Spionase & Kecerdasan Taktis
mixin SpionaseKecerdasanTaktis {
  void spionaseTaktis(String misi) {
    print('  → Menyusup, meretas sistem, dan bertahan hidup mandiri untuk $misi!');
  }
}

// 3. Penguasaan Senjata & Perlengkapan Khusus
mixin PerlengkapanKhusus {
  void pakaiPerlengkapan(String alat, String tujuan) {
    print('  → Menggunakan $alat menuju/menghadapi $tujuan!');
  }
}

// Karakter 1: Leon S. Kennedy (3 kemampuan)
class LeonKennedy extends Pahlawan
    with KemampuanBertarungSenjata, KelincahanRefleks, DayaTahanTubuh {
  LeonKennedy(super.nama, super.level);

  void status() => print('[$nama - Agen DSO (Lvl $level)]');
}

// Karakter 2: Ada Wong (3 kemampuan)
class AdaWong extends Pahlawan
    with KelincahanBelaDiriAkrobatik, SpionaseKecerdasanTaktis, PerlengkapanKhusus {
  AdaWong(super.nama, super.level);

  void status() => print('[$nama - Agen Misterius (Lvl $level)]');
}

void main() {
  var leon = LeonKennedy('Leon S. Kennedy', 35);
  leon.status();
  leon.bertarungDanSenjata('kapak taktis (hatchet)', 'Ganado/Plagas', 120);
  leon.manuverRefleks('jebakan laser');
  leon.tahanAncaman('Tyrant & Regenerator');

  print('---');

  var ada = AdaWong('Ada Wong', 38);
  ada.status();
  ada.belaDiriAkrobatik('Fan Kick & Back Kick');
  ada.spionaseTaktis('mencuri sampel virus');
  ada.pakaiPerlengkapan('Hookshot & I.R.I.S.', 'dataran tinggi');
}