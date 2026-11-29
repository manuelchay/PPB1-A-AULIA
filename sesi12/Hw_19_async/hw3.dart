Stream<int> antrian() async* {
  for (int i = 1; i <= 10; i++) {
    await Future.delayed(Duration(milliseconds: 50));
    yield i;
  }
}

void main() async {
  int jumlah = 0;

  await for (int nomor in antrian()) {
    print('Melayani antrian $nomor');
    jumlah++;
    if (nomor == 3) {
      print('Loket tutup');
      break;
    }
  }

  print('Total dilayani: $jumlah');
}