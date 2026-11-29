// Stream Generator: Mensimulasikan pembaruan sensor suhu berkala
Stream<double> streamSensorSuhu() async* {
  final dataSuhu = [34.5, 35.9, 38.2, 41.5, 36.8];

  for (final suhu in dataSuhu) {
    // Simulasi jeda antar pembacaan sensor (100 ms)
    await Future.delayed(Duration(milliseconds: 100));
    yield suhu; // Memancarkan data suhu terbaru
  }
}

void main() async {
  print('Sistem monitoring ruang server aktif...');
  double totalSuhu = 0;
  int hitung = 0;

  // Mendengarkan data stream secara real-time
  await for (final suhu in streamSensorSuhu()) {
    if (suhu > 40.0) {
      print('BAHAYA: Suhu $suhu°C melampaui batas aman! Sensor dimatikan.');
      break; // Menghentikan pembacaan stream lebih awal
    }

    print('  Data sensor: $suhu°C');
    totalSuhu += suhu;
    hitung++;
  }

  // Menghitung rata-rata suhu selama kondisi aman
  if (hitung > 0) {
    print('Rata-rata suhu aman: ${(totalSuhu / hitung).toStringAsFixed(2)}°C');
  }
}
