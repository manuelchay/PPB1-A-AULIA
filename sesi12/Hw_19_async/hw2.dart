Future<int> ambilSks(String kode) async {
  await Future.delayed(Duration(milliseconds: 100));
  if (kode == 'TI301') {
    return 3;
  }
  throw StateError('Mata kuliah $kode tidak ditemukan');
}

void main() async {
  for (var kode in ['TI301', 'XX999']) {
    try {
      int sks = await ambilSks(kode);
      print('$kode: $sks SKS');
    } catch (e) {
      print('Gagal: $e');
    } finally {
      print('Pencarian $kode selesai');
    }
  }
}