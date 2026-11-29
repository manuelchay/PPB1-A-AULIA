// Simulasi request server autentikasi (jeda 150 ms)
Future<bool> autentikasi(String user, String pass) async {
  await Future.delayed(Duration(seconds: 2));
  return user == 'admin' && pass == 'polita123';
}

// Simulasi request data profil pengguna (jeda 100 ms)
Future<Map<String, dynamic>> ambilProfil(String user) async {
  await Future.delayed(Duration(seconds: 2));
  return {
    'user': user,
    'nama': 'Administrator Utama',
    'role': 'Super Admin',
  };
}

// Fungsi orkestrasi login
Future<void> prosesLogin(String user, String pass) async {
  print('Memproses login untuk $user...');

  // Menunggu hasil autentikasi
  bool isSukses = await autentikasi(user, pass);

  if (isSukses) {
    // Menunggu hasil profil
    var profil = await ambilProfil(user);
    print('Login Berhasil! Selamat datang, ${profil['nama']} (${profil['role']}).');
  } else {
    print('Login Gagal: Kredensial tidak valid!');
  }
}

void main() async {
  // Skenario 1: Kredensial Benar
  await prosesLogin('admin', 'polita123');

  print('---');

  // Skenario 2: Kredensial Salah
  await prosesLogin('Namtan', 'salah123');
}
