enum Semester {
  ganjil,
  genap,
  pendek,
}

void main() {
  for (var s in Semester.values) {
    print('${s.index}: ${s.name}');
  }

  var sekarang = Semester.ganjil;
  print(sekarang == Semester.ganjil);
}