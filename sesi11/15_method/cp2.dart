class Uang {
  final int nominal;

  Uang(this.nominal);

  // 1. Operator Penjumlahan (+)
  Uang operator +(Uang lain) => Uang(nominal + lain.nominal);

  // 2. Operator Pengurangan (-)
  Uang operator -(Uang lain) {
    if (nominal < lain.nominal) {
      print('Peringatan: Saldo menjadi minus!');
    }
    return Uang(nominal - lain.nominal);
  }

  // 3. Operator Perkalian (*) dengan skalar int
  Uang operator *(int kelipatan) => Uang(nominal * kelipatan);

  // 4. Operator Perbandingan (>)
  bool operator >(Uang lain) => nominal > lain.nominal;

  // 5. Operator Kesamaan (==) dan hashCode
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Uang && runtimeType == other.runtimeType && nominal == other.nominal);

  @override
  int get hashCode => nominal.hashCode;

  @override
  String toString() => 'Rp $nominal';
}

void main() {
  var a = Uang(50000);
  var b = Uang(20000);

  print('a = $a');
  print('b = $b');
  print('a + b = ${a + b}');
  print('a - b = ${a - b}');
  print('b * 3 = ${b * 3}');
  print('Apakah a > b? ${a > b}');
  print('Apakah a == Uang(50000)? ${a == Uang(50000)}');
  print('Apakah a != b? ${a != b}');
}
