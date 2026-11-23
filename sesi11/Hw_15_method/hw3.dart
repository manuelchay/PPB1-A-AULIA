class DurasiVideo {
  int _totalDetik;

  DurasiVideo(this._totalDetik);

  int get jam => _totalDetik ~/ 3600;
  int get menit => (_totalDetik % 3600) ~/ 60;
  int get detik => _totalDetik % 60;

  String get format => '$jam jam $menit menit $detik detik';

  int get totalMenit => _totalDetik ~/ 60;
  set totalMenit(int nilai) {
    _totalDetik = nilai * 60;
  }
}

void main() {
  var durasi = DurasiVideo(3725);
  print(durasi.format);

  durasi.totalMenit = 90;
  print(durasi.format);
}