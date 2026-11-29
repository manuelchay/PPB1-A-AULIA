Future<bool> cekLogin(String username, String password) async {
  await Future.delayed(Duration(milliseconds: 200));
  return username == 'Namtan Tipnaree' && password == 'rahasia';
}

void main() async {
  print('Login Namtan...');
  bool hasilNamtan = await cekLogin('Namtan Tipnaree', 'rahasia');
  print(hasilNamtan ? 'Berhasil' : 'Gagal');

  print('Login Racha...');
  bool hasilRacha = await cekLogin('Rachanun', '123');
  print(hasilRacha ? 'Berhasil' : 'Gagal');
}