// 1. Enum Status Pesanan dengan Transisi Alur (State Machine)
enum StatusPesanan {
  menungguPembayaran('Menunggu Pembayaran'),
  diproses('Sedang Dimasak'),
  diantar('Dalam Pengantaran'),
  selesai('Pesanan Diterima'),
  dibatalkan('Pesanan Dibatalkan');

  final String label;
  const StatusPesanan(this.label);

  // Getter transisi tahap berikutnya menggunakan exhaustive switch expression
  StatusPesanan? get tahapBerikutnya => switch (this) {
    StatusPesanan.menungguPembayaran => StatusPesanan.diproses,
    StatusPesanan.diproses => StatusPesanan.diantar,
    StatusPesanan.diantar => StatusPesanan.selesai,
    StatusPesanan.selesai => null, // Titik akhir alur sukses
    StatusPesanan.dibatalkan => null, // Titik akhir alur pembatalan
  };

  // Helper getter untuk mengecek apakah alur sudah mencapai tahap final
  bool get isFinal => this == selesai || this == dibatalkan;
}

// 2. Class Pengelolaan Pesanan
class PesananMakanan {
  final String kodePesanan;
  final String namaPemesan;
  StatusPesanan status = StatusPesanan.menungguPembayaran;

  PesananMakanan(this.kodePesanan, this.namaPemesan);

  void prosesTahapBerikutnya() {
    final next = status.tahapBerikutnya;
    if (next != null) {
      status = next;
      print('Pesanan $kodePesanan ($namaPemesan): Status diperbarui -> ${status.label}');
    } else {
      print('Pesanan $kodePesanan ($namaPemesan): Alur sudah berakhir (${status.label})');
    }
  }

  void info() {
    print('[$kodePesanan] Pemesan: $namaPemesan | Status: ${status.label} (Index: ${status.index}, Final: ${status.isFinal})');
  }
}

void main() {
  var pesanan = PesananMakanan('ORD-8821', 'Namtan Tipnaree');
  pesanan.info();

  print('');
  print('Simulasi pembaruan status pesanan:');
  pesanan.prosesTahapBerikutnya(); // Berubah menjadi: Sedang Dimasak
  pesanan.prosesTahapBerikutnya(); // Berubah menjadi: Dalam Pengantaran
  pesanan.prosesTahapBerikutnya(); // Berubah menjadi: Pesanan Diterima
  pesanan.prosesTahapBerikutnya(); // Alur sudah berakhir (null)

  print('');
  pesanan.info();
}
