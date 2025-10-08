import 'package:flutter/material.dart';
import 'keranjang_page.dart';


// Halaman utama Menu Minuman Modern ☕
class MinumanPage extends StatefulWidget {
  const MinumanPage({super.key});

  @override
  State<MinumanPage> createState() => _MinumanPageState();
}

class _MinumanPageState extends State<MinumanPage> {
  // Daftar menu minuman modern
  final List<Map<String, String>> menus = const [
    {
      "name": "Cappuccino",
      "description": "Kopi espresso dengan susu berbusa",
      "price": "25000",
      "image": "assets/images/cappuccino.png"
    },
    {
      "name": "Latte",
      "description": "Espresso dengan susu hangat creamy",
      "price": "28000",
      "image": "assets/images/latte.png"
    },
    {
      "name": "Matcha Latte",
      "description": "Susu dengan bubuk teh hijau Jepang",
      "price": "30000",
      "image": "assets/images/matcha.png"
    },
    {
      "name": "Milkshake Cokelat",
      "description": "Susu segar dengan cokelat kental",
      "price": "22000",
      "image": "assets/images/milkshake.png"
    },
    {
      "name": "Smoothie Berry",
      "description": "Campuran buah berry segar dengan yoghurt",
      "price": "35000",
      "image": "assets/images/smoothie.png"
    },
    {
      "name": "Boba Tea",
      "description": "Teh susu dengan topping boba kenyal",
      "price": "27000",
      "image": "assets/images/boba.png"
    },
    {
      "name": "Mojito Mocktail",
      "description": "Perpaduan mint, lemon, dan soda segar",
      "price": "32000",
      "image": "assets/images/mojito.png"
    },
    {
      "name": "Es Kopi Susu",
      "description": "Kopi dingin dengan campuran susu manis",
      "price": "20000",
      "image": "assets/images/es_kopi.png"
    },
  ];

  String searchQuery = "";
  final List<Map<String, dynamic>> keranjang = [];

  void tambahKeKeranjang(Map<String, String> menu) {
    setState(() {
      final index = keranjang.indexWhere((item) => item['nama'] == menu['name']);
      if (index != -1) {
        keranjang[index]['qty'] += 1;
      } else {
        keranjang.add({
          'nama': menu['name'],
          'harga': int.parse(menu['price']!),
          'qty': 1,
          'image': menu['image'],
        });
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${menu['name']} ditambahkan ke keranjang 🧺"),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => KeranjangPage(keranjang: keranjang),
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 🔍 Search bar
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

            // 🍹 List menu minuman
            Expanded(
              child: Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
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
                          menu["image"]!,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        ),
                      ),
                      title: Text(menu["name"]!),
                      subtitle: Text(menu["description"]!),
                      trailing: IconButton(
                        icon: const Icon(Icons.add_shopping_cart),
                        color: Colors.blue[400],
                        onPressed: () => tambahKeKeranjang(menu),
                      ),
                      onTap: () {
                        Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => KeranjangPage(keranjang: keranjang),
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

// Halaman detail minuman 🍸
class MinumanDetailPage extends StatelessWidget {
  final Map<String, String> menu;
  final Function(Map<String, String>) onTambah;

  const MinumanDetailPage({
    super.key,
    required this.menu,
    required this.onTambah,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
        backgroundColor: Colors.blue[400],
        title: Text(menu["name"]!),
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
              "Harga: Rp ${menu["price"]!}",
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const Spacer(),
            Center(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue[400],
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text(
                  "Tambah ke Keranjang",
                  style: TextStyle(fontSize: 18),
                ),
                onPressed: () {
                  onTambah(menu);
                  Navigator.pop(context);
                },
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// Halaman keranjang minuman ☕🧺
class KeranjangPage extends StatelessWidget {
  final List<Map<String, dynamic>> keranjang;

  const KeranjangPage({super.key, required this.keranjang});

  @override
  Widget build(BuildContext context) {
    int total = keranjang.fold(
        0, (sum, item) => sum + (item['harga'] * item['qty'] as int));

    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
        backgroundColor: Colors.blue[400],
        title: const Text("Keranjang"),
      ),
      body: keranjang.isEmpty
          ? const Center(child: Text("Keranjang kosong ☕"))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: keranjang.length,
                    itemBuilder: (context, index) {
                      final item = keranjang[index];
                      return ListTile(
                        leading: Image.asset(
                          item['image'],
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        ),
                        title: Text(item['nama']),
                        subtitle: Text("Rp ${item['harga']} x ${item['qty']}"),
                        trailing: Text(
                            "Rp ${(item['harga'] * item['qty']).toString()}"),
                      );
                    },
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  color: Colors.blue[100],
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Total:",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "Rp $total",
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
