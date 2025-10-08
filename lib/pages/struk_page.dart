import 'package:flutter/material.dart';

class StrukPage extends StatelessWidget {
  final String namaPembeli;
  final double totalHarga;

  const StrukPage({super.key, required this.namaPembeli, required this.totalHarga});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final tanggal = "${now.day}/${now.month}/${now.year} • ${now.hour}:${now.minute}";

    return Scaffold(
      appBar: AppBar(
        title: const Text('Struk Pembelian 🧾'),
        backgroundColor: Colors.brown,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: Text(
                    "Toko Dita Manis 🍰",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                  ),
                ),
                const Divider(),
                Text("Nama Pembeli: $namaPembeli"),
                Text("Total Harga: Rp ${totalHarga.toStringAsFixed(0)}"),
                Text("Tanggal: $tanggal"),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                    backgroundColor: Colors.green,
                  ),
                  child: const Text(
                    'Selesai ✅',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}