import 'package:flutter/material.dart';
import '../models/menu.dart';
import '../models/makanan.dart';
import '../models/minuman.dart';

class ProdukPage extends StatelessWidget {
  const ProdukPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Data produk pakai model Makanan & Minuman
    final List<Menu> produkList = [
      Makanan("Roti Tawar", 15000, "Makanan", "Roti"),
      Makanan("Croissant", 12000, "Makanan", "Pastry"),
      Makanan("Donat Coklat", 10000, "Makanan", "Donat"),
      Makanan("Kue Tart", 85000, "Makanan", "Kue"),
      Minuman("Kopi Hitam", 12000, "Minuman", "Medium"),
      Minuman("Teh Manis", 8000, "Minuman", "Large"),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Produk"),
        backgroundColor: Colors.brown[400],
      ),
      body: ListView.builder(
        itemCount: produkList.length,
        itemBuilder: (context, index) {
          final produk = produkList[index];

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 4,
            child: ListTile(
              leading: Icon(
                produk is Makanan ? Icons.fastfood : Icons.local_drink,
                size: 40,
                color: Colors.brown,
              ),
              title: Text(
                produk.nama,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text("Rp ${produk.harga}"),
              trailing: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown[300],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content:
                          Text("${produk.nama} ditambahkan ke keranjang"),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
                child: const Text("Beli"),
              ),
            ),
          );
        },
      ),
    );
  }
}
