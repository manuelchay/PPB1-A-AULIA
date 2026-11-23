class PencatatAktivitas {
  final List<String> riwayat = [];

  @override
  dynamic noSuchMethod(Invocation invocation) {
    final namaMember = invocation.memberName.toString();
    final args = invocation.positionalArguments;
    riwayat.add('$namaMember $args');
    return null;
  }
}

void main() {
  dynamic p = PencatatAktivitas();
  p.login('Nyoman Ayu Carmenita');
  p.bukaModul('KRS Online');
  p.logout();

  for (var log in (p as PencatatAktivitas).riwayat) {
    print(log);
  }
}