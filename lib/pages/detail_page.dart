import 'package:flutter/material.dart';

class MenuDetailPage extends StatelessWidget {
  final Map<String, String> menu;
  const MenuDetailPage({super.key, required this.menu});

  // Fungsi untuk memilih ikon sesuai string
  IconData getIcon(String name) {
    switch (name) {
      case "coffee":
        return Icons.coffee;
      case "breakfast_dining":
        return Icons.breakfast_dining;
      case "cake":
        return Icons.cake;
      case "local_pizza":
        return Icons.local_pizza;
      default:
        return Icons.food_bank;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(menu["name"]!),
        backgroundColor: Colors.brown[400],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              getIcon(menu["icon"]!),
              size: 120,
              color: Colors.brown[300],
            ),
            const SizedBox(height: 24),
            Text(
              menu["name"]!,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              menu["description"]!,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 24),
            Text(
              "Harga: ${menu["price"]!}",
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.brown,
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.brown[400],
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Anda menambahkan ${menu["name"]!} ke keranjang!"),
                  ),
                );
              },
              child: const Text(
                "Tambah ke Keranjang",
                style: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
