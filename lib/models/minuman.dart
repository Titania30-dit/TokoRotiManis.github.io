import 'menu.dart';

// ================= SUBCLASS MINUMAN =================
class Minuman extends Menu {
  String _ukuran;

  Minuman(String nama, int harga, String kategori, this._ukuran)
      : super(nama, harga, kategori);

  String get ukuran => _ukuran;

  set ukuran(String value) {
    if (value.isNotEmpty) _ukuran = value;
  }

  @override
  void info() {
    print("Minuman: $nama, Harga: Rp $harga, Ukuran: $ukuran");
  }
}
