import 'package:flutter/material.dart';

// Halaman utama Menu
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  // Daftar menu dengan gambar
  final List<Map<String, String>> menus = const [
    {
      "name": "Roti Kopi",
      "description": "Roti hangat aroma kopi",
      "price": "Rp 12.000",
      "image": "assets/images/roti_kopi.png"
    },
    {
      "name": "Croissant",
      "description": "Croissant mentega lembut",
      "price": "Rp 15.000",
      "image": "assets/images/croissant.png"
    },
    
    {
      "name": "Roti Cokelat",
      "description": "Isi cokelat lumer",
      "price": "Rp 10.000",
      "image": "assets/images/roti_cokelat.png"
    },
    {
      "name": "Roti Keju",
      "description": "Taburan keju melimpah",
      "price": "Rp 14.000",
      "image": "assets/images/roti_keju.png"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown[50],
      appBar: AppBar(
        backgroundColor: Colors.brown[400],
        title: const Text("Menu Toko Roti"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 6,
          color: Colors.white,
          child: ListView.separated(
            itemCount: menus.length,
            separatorBuilder: (context, index) => const Divider(),
            itemBuilder: (context, index) {
              final menu = menus[index];
              return ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    menu["image"]!,
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                ),
                title: Text(menu["name"]!),
                subtitle: Text(menu["description"]!),
                trailing: Text(menu["price"]!),
                onTap: () {
                  // Navigasi ke halaman detail menu
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MenuDetailPage(menu: menu),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

// Halaman detail menu
class MenuDetailPage extends StatelessWidget {
  final Map<String, String> menu;
  const MenuDetailPage({super.key, required this.menu});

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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  menu["image"]!,
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              menu["name"]!,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              menu["description"]!,
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 16),
            Text(
              "Harga: ${menu["price"]!}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
