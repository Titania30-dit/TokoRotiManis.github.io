import 'package:flutter/material.dart';
import 'struk_page.dart';

class KeranjangPage extends StatelessWidget {
  final List<Map<String, dynamic>> keranjang;

  const KeranjangPage({super.key, required this.keranjang});

  double getTotalHarga() {
    double total = 0;
    for (var item in keranjang) {
      total += item['harga'] ?? 0;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final totalHarga = getTotalHarga();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Keranjang Belanja 🛍️'),
        backgroundColor: Colors.brown,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: keranjang.isEmpty
                  ? const Center(child: Text("Keranjang kosong 😢"))
                  : ListView.builder(
                      itemCount: keranjang.length,
                      itemBuilder: (context, index) {
                        final item = keranjang[index];
                        return Card(
                          child: ListTile(
                            leading: Image.asset(
                              item['gambar'],
                              width: 50,
                            ),
                            title: Text(item['nama']),
                            subtitle:
                                Text('Rp ${item['harga'].toStringAsFixed(0)}'),
                          ),
                        );
                      },
                    ),
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Total: Rp ${totalHarga.toStringAsFixed(0)}",
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 18),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    // Arahkan ke halaman Struk
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => StrukPage(
                          namaPembeli: 'Dita Titania', // bisa diganti dinamis
                          totalHarga: totalHarga,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.receipt_long),
                  label: const Text("Bayar"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.brown,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
