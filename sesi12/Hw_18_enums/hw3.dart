enum Hari {
  senin,
  selasa,
  rabu,
  kamis,
  jumat,
  sabtu,
  minggu,
}

String kegiatan(Hari h) => switch (h) {
      Hari.sabtu || Hari.minggu => 'Libur',
      Hari.senin => 'Kuliah PPB 1',
      _ => 'Kuliah lain',
    };

void main() {
  var h = Hari.rabu;
  print(h.index);
  print(h.name);
  print(Hari.values[0]);

  print(kegiatan(Hari.senin));
  print(kegiatan(h));
  print(kegiatan(Hari.minggu));
}