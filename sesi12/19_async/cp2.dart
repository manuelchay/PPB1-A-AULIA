// Helper functions untuk simulasi proses asinkron
Future<String> ambilDariServer() async {
  await Future.delayed(Duration(seconds: 2));
  return 'Data Berhasil Dimuat';
}

Future<String> prosesA() async {
  await Future.delayed(Duration(seconds: 3));
  return 'Selesai A';
}

Future<String> prosesB() async {
  await Future.delayed(Duration(seconds: 3));
  return 'Selesai B';
}

// 1. Otomatis membungkus return value menjadi Future<int>
Future<int> hitungTotal() async {
  return 100; // Otomatis dibungkus menjadi Future<int> bernilai 100
}

// 2. Menangani error dengan try-catch
Future<void> bacaData() async {
  try {
    var data = await ambilDariServer();
    print('Data: $data');
  } catch (e) {
    print('Terjadi kesalahan: $e');
  } finally {
    print('Sesi koneksi ditutup.');
  }
}

// 3. Eksekusi bersamaan (paralel) dengan Future.wait
void main() async {
  print('--- Uji Bagian 1: Otomatis Future ---');
  int total = await hitungTotal();
  print('Hasil hitungTotal: $total');

  print('\n--- Uji Bagian 2: Try-Catch-Finally ---');
  await bacaData();

  print('\n--- Uji Bagian 3: Future.wait ---');
  var hasil = await Future.wait([
    prosesA(),
    prosesB(),
  ]);
  print('Hasil Future.wait: $hasil');
}
