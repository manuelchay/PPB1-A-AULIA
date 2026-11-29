// 1. CLASS: Entitas dengan state mandiri dan constructor
class Transaksi {
  final String id;
  final int total;

  Transaksi(this.id, this.total);

  void info() {
    print('Transaksi [$id] - Total Belanja: Rp $total');
  }
}

// 2. MIXIN: Murni kumpulan kemampuan modular (tanpa constructor)
mixin NotifikasiSms {
  void kirimSms(String noHp, String pesan) {
    print('SMS terkirim ke $noHp: $pesan');
  }
}

// 3. MIXIN CLASS: Memiliki peran ganda (bisa di-extend DAN bisa di-with)
mixin class KalkulatorPajak {
  int hitungPpn(int nominal) {
    return (nominal * 11) ~/ 100; // PPN 11%
  }
}

// 4. Subclass Transaksi yang menyematkan NotifikasiSms dan KalkulatorPajak via 'with'
class InvoiceOnline extends Transaksi with NotifikasiSms, KalkulatorPajak {
  final String namaPelanggan;

  InvoiceOnline(super.id, super.total, this.namaPelanggan);

  void prosesInvoice(String noHp) {
    info(); // Dari class Transaksi
    int ppn = hitungPpn(total); // Dari KalkulatorPajak (dipakai sebagai mixin)
    int grandTotal = total + ppn;
    print('Pelanggan: $namaPelanggan | PPN (11%): Rp $ppn | Total Akhir: Rp $grandTotal');
    kirimSms(noHp, 'Tagihan sebesar Rp $grandTotal siap dibayar.'); // Dari NotifikasiSms
  }
}

// 5. Class lain yang memanfaatkan KalkulatorPajak sebagai superclass lewat 'extends'
class ModulPajakTahunan extends KalkulatorPajak {
  void buatLaporan(String divisi, int omset) {
    int pajak = hitungPpn(omset); // Diwarisi dari KalkulatorPajak lewat extends
    print('Laporan Pajak Divisi $divisi: Rp $pajak');
  }
}

void main() {
  // Pengujian 1: InvoiceOnline menggunakan class, mixin, dan mixin class (via with)
  print('=== Skenario 1: Invoice Online ===');
  var inv = InvoiceOnline('INV-2026-001', 1000000, 'Film Rachanun Mahawan');
  inv.prosesInvoice('08123456789');

  print('');

  // Pengujian 2: ModulPajakTahunan mewarisi KalkulatorPajak lewat extends
  print('=== Skenario 2: Menggunakan mixin class sebagai Superclass ===');
  var laporan = ModulPajakTahunan();
  laporan.buatLaporan('Operasional IT', 50000000);

  print('');

  // Pengujian 3: KalkulatorPajak juga dapat diinstansiasi langsung sebagai objek mandiri
  print('=== Skenario 3: Instansiasi Langsung mixin class ===');
  var pajakLangsung = KalkulatorPajak();
  print('Pajak nominal Rp 2.000.000 = Rp ${pajakLangsung.hitungPpn(2000000)}');
}
