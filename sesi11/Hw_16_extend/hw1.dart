// Superclass: Rekening Bank Umum
class RekeningBank {
  final String nomor;
  int saldo;

  RekeningBank(this.nomor, this.saldo);

  void setor(int jumlah) {
    saldo += jumlah;
    print('Setor Rp $jumlah berhasil. Saldo sekarang: Rp $saldo');
  }

  bool tarik(int jumlah) {
    if (saldo >= jumlah) {
      saldo -= jumlah;
      return true;
    }
    return false;
  }
}

// Subclass: Tabungan Berbunga (Menambahkan Bunga dan Biaya Admin)
class TabunganBerbunga extends RekeningBank {
  final int biayaAdmin = 2500;

  TabunganBerbunga(super.nomor, super.saldo);

  void tambahBunga(double persen) {
    int bunga = (saldo * persen ~/ 100);
    setor(bunga); // Menambahkan bunga menggunakan method setor dari superclass
    print('Bunga ${persen}% (Rp $bunga) ditambahkan. Saldo: Rp $saldo');
  }

  @override
  bool tarik(int jumlah) {
    int totalPenarikan = jumlah + biayaAdmin;
    bool berhasil = super.tarik(totalPenarikan); // Memanggil method tarik di superclass
    
    if (berhasil) {
      print('Tarik Rp $jumlah + Admin Rp $biayaAdmin berhasil. Sisa saldo: Rp $saldo');
    } else {
      print('Penarikan gagal: Saldo tidak mencukupi (Total tagihan: Rp $totalPenarikan, Saldo saat ini: Rp $saldo)');
    }
    return berhasil;
  }
}

void main() {
  // Membuat rekening dengan saldo awal 500.000
  var tabungan = TabunganBerbunga('ACC-999', 500000);

  // Menambahkan bunga 5%
  tabungan.tambahBunga(5.0);

  // Melakukan penarikan 100.000 (otomatis ditambah biaya admin Rp 2500)
  tabungan.tarik(100000);
}