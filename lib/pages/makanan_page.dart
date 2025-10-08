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
      "price": "28000",
      "image": "assets/images/cheesecake.png"
    },
    {
      "name": "Red Velvet",
      "description": "Kue merah lembut dengan cream cheese frosting",
      "price": "30000",
      "image": "assets/images/red_velvet.png"
    },
    {
      "name": "Cupcake",
      "description": "Kue mungil manis dengan topping buttercream",
      "price": "15000",
      "image": "assets/images/cupcake.png"
    },
    {
      "name": "Macaron",
      "description": "Kue khas Prancis dengan berbagai rasa",
      "price": "22000",
      "image": "assets/images/macaron.png"
    },
    {
      "name": "Tiramisu",
      "description": "Kue Italia dengan kopi dan krim mascarpone",
      "price": "32000",
      "image": "assets/images/tiramisu.png"
    },
    {
      "name": "Brownies",
      "description": "Cokelat panggang legit dan fudgy",
      "price": "18000",
      "image": "assets/images/brownies.png"
    },
    {
      "name": "Pudding Caramel",
      "description": "Puding lembut dengan saus karamel manis",
      "price": "14000",
      "image": "assets/images/pudding.png"
    },
    {
      "name": "Mousse",
      "description": "Kue krim lembut dengan tekstur airy",
      "price": "20000",
      "image": "assets/images/mousse.png"
    },
  ];

  // variabel pencarian
  String searchQuery = "";

  // daftar keranjang
  final List<Map<String, dynamic>> keranjang = [];

  // fungsi tambah ke keranjang (sama seperti di halaman makanan)
  void tambahKeKeranjang(Map<String, String> menu) {
    setState(() {
      final index =
          keranjang.indexWhere((item) => item['nama'] == menu['name']);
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
            // search bar
            TextField(
              decoration: InputDecoration(
                hintText: "Cari kue...",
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

            // list menu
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
                        color: Colors.pink[400],
                        onPressed: () => tambahKeKeranjang(menu),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => KueModernDetailPage(
                              menu: menu,
                              onTambah: tambahKeKeranjang,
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

// Halaman detail kue modern
class KueModernDetailPage extends StatelessWidget {
  final Map<String, String> menu;
  final Function(Map<String, String>) onTambah;

  const KueModernDetailPage({
    super.key,
    required this.menu,
    required this.onTambah,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        backgroundColor: Colors.pink[400],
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
                  backgroundColor: Colors.pink[400],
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

// Halaman keranjang (sesuai makanan page)
class KeranjangPage extends StatelessWidget {
  final List<Map<String, dynamic>> keranjang;

  const KeranjangPage({super.key, required this.keranjang});

  @override
  Widget build(BuildContext context) {
    int total = keranjang.fold(
        0, (sum, item) => sum + (item['harga'] * item['qty'] as int));

    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        backgroundColor: Colors.pink[400],
        title: const Text("Keranjang"),
      ),
      body: keranjang.isEmpty
          ? const Center(child: Text("Keranjang kosong 🧁"))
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
                  color: Colors.pink[100],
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
