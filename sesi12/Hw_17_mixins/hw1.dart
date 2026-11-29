mixin NotifWhatsApp {
  void kirimWa(String noHp, String pesan) =>
      print('[WhatsApp ke $noHp]: $pesan'); //
}

mixin NotifEmail {
  void kirimEmail(String email, String pesan) =>
      print('[Email ke $email]: $pesan'); //
}

class LayananNotifikasi with NotifWhatsApp, NotifEmail {
  final String pengirim; //

  LayananNotifikasi(this.pengirim); //[cite: 1]
}

void main() {
  var notif = LayananNotifikasi('Server POLITAP'); 
  notif.kirimWa('081234567890', 'Kode OTP: 9821'); 
  notif.kirimEmail('marmutketibandinoo@politap.ac.id', 'Jadwal Kuliah Diperbarui'); //[cite: 1]
}