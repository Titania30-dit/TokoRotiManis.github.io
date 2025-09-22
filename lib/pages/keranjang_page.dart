import 'package:flutter/material.dart';

class KeranjangPage extends StatelessWidget {
  const KeranjangPage({super.key});

  @override
  Widget build(BuildContext context) {
    // sementara isi dummy
    List<Map<String, dynamic>> keranjang = [
      {"nama": "Roti Cokelat", "harga": 10000, "qty": 2},
      {"nama": "Croissant", "harga": 15000, "qty": 1},
    ];

    int total = keranjang.fold(
      0,
      (sum, item) => sum + (item["harga"] as int) * (item["qty"] as int),
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.brown[400],
        title: const Text("Keranjang Belanja"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: keranjang.length,
                itemBuilder: (context, index) {
                  var item = keranjang[index];
                  return Card(
                    child: ListTile(
                      title: Text(item["nama"]),
                      subtitle: Text("Qty: ${item["qty"]}"),
                      trailing: Text("Rp ${item["harga"] * item["qty"]}"),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Total: Rp $total",
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Checkout berhasil! 🎉"),
                  ),
                );
              },
              child: const Text(
                "Checkout",
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            )
          ],
        ),
      ),
    );
  }
}
