import 'package:flutter/material.dart';
import 'keranjang_page.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Map<String, dynamic>> keranjang; // ✅ tipe data jelas

  const CustomAppBar({
    super.key,
    required this.title,
    required this.keranjang,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.brown[400],
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      centerTitle: true,
      actions: [
        IconButton(
          icon: const Icon(Icons.shopping_cart, color: Colors.white),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => KeranjangPage(keranjang: keranjang),
              ),
            );
          },
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
