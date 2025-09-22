
import 'package:flutter/material.dart';

// Halaman utama Menu Kue Modern
class KueModernPage extends StatefulWidget {
  const KueModernPage({super.key});

  @override
  State<KueModernPage> createState() => _KueModernPageState();
}

class _KueModernPageState extends State<KueModernPage> {
  // Daftar menu kue modern
  final List<Map<String, String>> menus = const [
    {
      "name": "Cheesecake",
      "description": "Kue lembut dengan cream cheese premium",
      "price": "Rp 28.000",
      "image": "assets/images/cheesecake.png"
    },
    {
      "name": "Red Velvet",
      "description": "Kue merah lembut dengan cream cheese frosting",
      "price": "Rp 30.000",
      "image": "assets/images/red_velvet.png"
    },
    {
      "name": "Cupcake",
      "description": "Kue mungil manis dengan topping buttercream",
      "price": "Rp 15.000",
      "image": "assets/images/cupcake.png"
    },
    {
      "name": "Macaron",
      "description": "Kue khas Prancis dengan berbagai rasa",
      "price": "Rp 22.000",
      "image": "assets/images/macaron.png"
    },
    {
      "name": "Tiramisu",
      "description": "Kue Italia dengan kopi dan krim mascarpone",
      "price": "Rp 32.000",
      "image": "assets/images/tiramisu.png"
    },
    {
      "name": "Brownies",
      "description": "Cokelat panggang legit dan fudgy",
      "price": "Rp 18.000",
      "image": "assets/images/brownies.png"
    },
    {
      "name": "Pudding Caramel",
      "description": "Puding lembut dengan saus karamel manis",
      "price": "Rp 14.000",
      "image": "assets/images/pudding.png"
    },
    {
      "name": "Mousse",
      "description": "Kue krim lembut dengan tekstur airy",
      "price": "Rp 20.000",
      "image": "assets/images/mousse.png"
    },
  ];

  // variabel pencarian
  String searchQuery = "";

  // keranjang
  List<Map<String, String>> cart = [];

  void addToCart(Map<String, String> menu) {
    setState(() {
      cart.add(menu);
    });
  }

  @override
  Widget build(BuildContext context) {
    // Filter list berdasarkan pencarian
    final filteredMenus = menus.where((menu) {
      final name = menu["name"]!.toLowerCase();
      final query = searchQuery.toLowerCase();
      return name.contains(query);
    }).toList();

    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        backgroundColor: Colors.pink[400],
        title: const Text("Menu Kue Modern"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => KeranjangPage(cart: cart),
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
            // Search bar
            TextField(
              decoration: InputDecoration(
                hintText: "Cari kue...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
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

            // List kue modern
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
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => KueModernDetailPage(
                              menu: menu,
                              onBuy: addToCart,
                            ),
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

// Halaman detail menu kue modern
class KueModernDetailPage extends StatelessWidget {
  final Map<String, String> menu;
  final Function(Map<String, String>) onBuy;

  const KueModernDetailPage({
    super.key,
    required this.menu,
    required this.onBuy,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(menu["name"]!),
        backgroundColor: Colors.pink[400],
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
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pink[400],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () {
                  onBuy(menu);
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("${menu["name"]} ditambahkan ke keranjang")),
                  );
                },
                child: const Text(
                  "Beli",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Halaman Keranjang
class KeranjangPage extends StatelessWidget {
  final List<Map<String, String>> cart;

  const KeranjangPage({super.key, required this.cart});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Keranjang"),
        backgroundColor: Colors.pink[400],
      ),
      body: cart.isEmpty
          ? const Center(child: Text("Keranjang kosong"))
          : ListView.builder(
              itemCount: cart.length,
              itemBuilder: (context, index) {
                final item = cart[index];
                return ListTile(
                  leading: Image.asset(item["image"]!, width: 50, height: 50, fit: BoxFit.cover),
                  title: Text(item["name"]!),
                  subtitle: Text(item["price"]!),
                );
              },
            ),
    );
  }
}
