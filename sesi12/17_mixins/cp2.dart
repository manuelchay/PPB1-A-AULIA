// 1. Superclass: Elemen Dasar Antarmuka
class KomponenUI {
  final String id;
  KomponenUI(this.id);

  void render() => print('[$id] Merender komponen ke layar ponsel.');
}

// 2. Mixin dengan Klausa 'on'
// Membatasi mixin hanya bisa disematkan pada subclass dari KomponenUI
mixin AnimasiFadeIn on KomponenUI {
  void tampilkanDenganAnimasi() {
    super.render(); // Boleh memanggil render() milik KomponenUI
    print('[$id] Menjalankan efek animasi fade-in transisi 300ms.');
  }
}

// 3. Mixin dengan Abstract Member
// Mengharuskan class pemakai untuk menyediakan implementasi onKlik()
mixin BisaDiklik {
  void onKlik(); // Abstract method: kontrak wajib bagi class pemakai

  void tanganiSentuhan() {
    print('Sentuhan layar terdeteksi!');
    onKlik();
  }
}

// 4. Subclass konkret yang menyematkan kedua mixin
class TombolKirim extends KomponenUI with BisaDiklik, AnimasiFadeIn {
  final String label;

  TombolKirim(super.id, this.label);

  @override
  void onKlik() {
    print('[$label] Aksi dijalankan: Formulir pendaftaran berhasil dikirim!');
  }
}

void main() {
  var btn = TombolKirim('btn-kirim-01', 'KIRIM KRS');
  btn.tampilkanDenganAnimasi();
  btn.tanganiSentuhan();

  // Bagian yang tidak bisa dilakukan (Compile Error):
  // var m1 = AnimasiFadeIn(); // Error: Mixin tidak bisa diinstansiasi langsung
  // var m2 = BisaDiklik();    // Error: Mixin tidak bisa diinstansiasi langsung
  var panel = KomponenUI('panel-01');
  // panel.tanganiSentuhan();   // Error: KomponenUI tidak menyematkan BisaDiklik
}
