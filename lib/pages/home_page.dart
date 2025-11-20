import 'package:flutter/material.dart';
import 'product_page.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cart")),
      body: const Center(child: Text("Cart Page")),
    );
  }
}

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notifications")),
      body: const Center(child: Text("Notifications Page")),
    );
  }
}

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  _BottomNavBarState createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int hoveredIndex = -1;

  final List<IconData> icons = [
    Icons.home_filled,
    Icons.search,
    Icons.shopping_cart_outlined,
    Icons.notifications_none,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(icons.length, (index) {
          bool isHovered = hoveredIndex == index;

          return MouseRegion(
            onEnter: (_) => setState(() => hoveredIndex = index),
            onExit: (_) => setState(() => hoveredIndex = -1),
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () {
                switch (index) {
                  case 0:
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const HomePage()),
                    );
                    break;
                  case 1:
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ProductPage()),
                    );
                    break;
                  case 2:
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CartPage()),
                    );
                    break;
                  case 3:
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const NotificationsPage()),
                    );
                    break;
                }
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 100),
                padding: const EdgeInsets.all(12),
                child: Transform.translate(
                  offset: Offset(0, isHovered ? -20 : 0),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 100),
                    decoration: BoxDecoration(
                      color: isHovered
                          ? const Color(0xFFE44E68)
                          : Colors.transparent,
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(8),
                    child: Icon(
                      icons[index],
                      color: isHovered
                          ? Colors.white
                          : (index == 0 ? const Color(0xFFE44E68) : Colors.grey),
                      size: 28,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Map<String, bool> favorites = {};

  Widget categoryChip(String label, bool selected, BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                ProductPage(initialSearch: label == "All" ? "" : label),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFE44E68) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: const Color(0xFFE44E68),
            width: selected ? 0 : 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget shoeCard(String id, String image, String name, String price) {
    bool isFav = favorites[id] ?? false;

    return Container(
      width: 150,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.topRight,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  favorites[id] = !(favorites[id] ?? false);
                });
              },
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 100),
                transitionBuilder: (child, anim) =>
                    ScaleTransition(scale: anim, child: child),
                child: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  key: ValueKey(isFav),
                  color: isFav ? Colors.pink : Colors.grey[500],
                  size: 26,
                ),
              ),
            ),
          ),
          Image.asset(image, height: 90, fit: BoxFit.contain),
          const SizedBox(height: 8),
          Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text(price, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const pinkColor = Color(0xFFE44E68);

    return Scaffold(
      backgroundColor: const Color(0xFFFDF8F9),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Icon(Icons.menu, color: Colors.black),
        title: const Text(
          "Hi, Hriday",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: const [
          CircleAvatar(backgroundImage: AssetImage('assets/images/user.jpg')),
          SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text(
              "Choose your favourite shoe",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            TextField(
              textInputAction: TextInputAction.search,
              onSubmitted: (value) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductPage(initialSearch: value),
                  ),
                );
              },
              decoration: InputDecoration(
                hintText: "Search shoe",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 20),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  categoryChip("All", true, context),
                  categoryChip("Nike", false, context),
                  categoryChip("Adidas", false, context),
                  categoryChip("Puma", false, context),
                  categoryChip("Fila", false, context),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Up to\n50% Off",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: pinkColor,
                          ),
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const ProductPage()),
                            );
                          },
                          style: const ButtonStyle(
                            backgroundColor:
                                MaterialStatePropertyAll(pinkColor),
                            shape: MaterialStatePropertyAll(
                              StadiumBorder(),
                            ),
                          ),
                          child: const Text("Shop now"),
                        )
                      ],
                    ),
                  ),
                  Image.asset('assets/images/n1.jpg', height: 100),
                ],
              ),
            ),
            const SizedBox(height: 20),
            sectionTitle("Recommend for you"),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  shoeCard(
                      'nike1', 'assets/images/n1.jpg', "Nike Air Zoom", "\$930.80"),
                  shoeCard(
                      'nike2', 'assets/images/n2.jpg', "Nike Pegasus", "\$870.50"),
                  shoeCard(
                      'nike3', 'assets/images/n3.jpg', "Nike Phantom", "\$910.20"),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  shoeCard('adidas1', 'assets/images/a1.jpg', "Adidas ZX 500",
                      "\$450.00"),
                  shoeCard('adidas2', 'assets/images/a2.jpg', "Adidas UltraBoost",
                      "\$520.50"),
                  shoeCard('adidas3', 'assets/images/a3.jpg', "Adidas NMD R1",
                      "\$490.00"),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  shoeCard(
                      'puma1', 'assets/images/p1.jpg', "Puma Runner", "\$420.00"),
                  shoeCard(
                      'puma2', 'assets/images/p2.jpg', "Puma Ignite", "\$490.80"),
                  shoeCard(
                      'puma3', 'assets/images/p3.jpg', "Puma Street", "\$460.50"),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  shoeCard(
                      'fila1', 'assets/images/f1.jpg', "Fila Retro", "\$390.00"),
                  shoeCard(
                      'fila2', 'assets/images/f2.jpg', "Fila Wave", "\$410.50"),
                  shoeCard(
                      'fila3', 'assets/images/f3.jpg', "Fila Classic", "\$440.80"),
                ],
              ),
            ),
            const SizedBox(height: 50),
          ]),
        ),
      ),
      bottomNavigationBar: const BottomNavBar(),
    );
  }
}
