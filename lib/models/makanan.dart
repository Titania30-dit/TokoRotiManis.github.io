import 'menu.dart';

// ================= SUBCLASS MAKANAN =================
class Makanan extends Menu {
  String _jenis;

  Makanan(String nama, int harga, String kategori, this._jenis)
      : super(nama, harga, kategori);

  String get jenis => _jenis;

  set jenis(String value) {
    if (value.isNotEmpty) _jenis = value;
  }

  @override
  void info() {
    print("Makanan: $nama, Harga: Rp $harga, Jenis: $jenis");
  }
}
