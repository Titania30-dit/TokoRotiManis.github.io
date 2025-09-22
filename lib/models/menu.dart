// ================= SUPERCLASS =================
class Menu {
  String _nama;
  int _harga;
  String _kategori;

  Menu(this._nama, this._harga, this._kategori);

  // Getter
  String get nama => _nama;
  int get harga => _harga;
  String get kategori => _kategori;

  // Setter
  set nama(String value) {
    if (value.isNotEmpty) _nama = value;
  }

  set harga(int value) {
    if (value > 0) _harga = value;
  }

  set kategori(String value) {
    if (value.isNotEmpty) _kategori = value;
  }

  // Method default
  void info() {
    print("Menu: $_nama, Harga: Rp $_harga, Kategori: $_kategori");
  }
}
