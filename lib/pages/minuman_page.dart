import 'package:flutter/material.dart';


// Halaman utama Menu Minuman Modern
class MinumanPage extends StatefulWidget {
  const MinumanPage({super.key});

  @override
  State<MinumanPage> createState() => _MinumanPageState();
}

class _MinumanPageState extends State<MinumanPage> {
  // Daftar menu minuman modern (pakai gambar)
  final List<Map<String, String>> menus = const [
    {
      "name": "Cappuccino",
      "description": "Kopi espresso dengan susu berbusa",
      "price": "Rp 25.000",
      "image": "cappuccino.png"
    },
    {
      "name": "Latte",
      "description": "Espresso dengan susu hangat creamy",
      "price": "Rp 28.000",
      "image": "latte.png"
    },
    {
      "name": "Matcha Latte",
      "description": "Susu dengan bubuk teh hijau Jepang",
      "price": "Rp 30.000",
      "image": "matcha.png"
    },
    {
      "name": "Milkshake Cokelat",
      "description": "Susu segar dengan cokelat kental",
      "price": "Rp 22.000",
      "image": "milkshake.png"
    },
    {
      "name": "Smoothie Berry",
      "description": "Campuran buah berry segar dengan yoghurt",
      "price": "Rp 35.000",
      "image": "smoothie.png"
    },
    {
      "name": "Boba Tea",
      "description": "Teh susu dengan topping boba kenyal",
      "price": "Rp 27.000",
      "image": "boba.png"
    },
    {
      "name": "Mojito Mocktail",
      "description": "Perpaduan mint, lemon, dan soda segar",
      "price": "Rp 32.000",
      "image": "mojito.png"
    },
    {
      "name": "Es Kopi Susu",
      "description": "Kopi dingin dengan campuran susu manis",
      "price": "Rp 20.000",
      "image": "es_kopi.png"
    },
  ];

  // variabel pencarian
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    // Filter menu berdasarkan query
    final filteredMenus = menus.where((menu) {
      final name = menu["name"]!.toLowerCase();
      final query = searchQuery.toLowerCase();
      return name.contains(query);
    }).toList();

    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
        backgroundColor: Colors.blue[400],
        title: const Text("Menu Minuman Modern"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search bar
            TextField(
              decoration: InputDecoration(
                hintText: "Cari minuman...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
            const SizedBox(height: 16),

            // List minuman
            Expanded(
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 6,
                color: Colors.white,
                child: ListView.separated(
                  itemCount: filteredMenus.length,
                  separatorBuilder: (context, index) => const Divider(),
                  itemBuilder: (context, index) {
                    final menu = filteredMenus[index];
                    return ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          "assets/images/${menu["image"]!}",
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        ),
                      ),
                      title: Text(menu["name"]!),
                      subtitle: Text(menu["description"]!),
                      trailing: Text(
                        menu["price"]!,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MinumanDetailPage(menu: menu),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Halaman detail menu minuman modern
class MinumanDetailPage extends StatelessWidget {
  final Map<String, String> menu;
  const MinumanDetailPage({super.key, required this.menu});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(menu["name"]!),
        backgroundColor: Colors.blue[400],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                "assets/images/${menu["image"]!}",
                width: 200,
                height: 200,
                fit: BoxFit.cover,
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
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              "Harga: ${menu["price"]!}",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
