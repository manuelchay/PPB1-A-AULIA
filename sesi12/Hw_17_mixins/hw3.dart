mixin class IdentitasUuid {
  String get uuid => 'UUID-DEFAULT';

  @override
  bool operator ==(Object other) =>
      other is IdentitasUuid && uuid == other.uuid;

  @override
  int get hashCode => uuid.hashCode;
}

class PenggunaSistem with IdentitasUuid {
  final String _id;

  PenggunaSistem(this._id);

  @override
  String get uuid => _id;
}

void main() {
  var u1 = PenggunaSistem('USR-101');
  var u2 = PenggunaSistem('USR-101');
  var u3 = PenggunaSistem('USR-102');

  print('u1 == u2: ${u1 == u2}');
  print('u1 == u3: ${u1 == u3}');
}