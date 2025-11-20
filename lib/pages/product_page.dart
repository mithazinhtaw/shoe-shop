import 'package:flutter/material.dart';

class Shoe {
  final String name;
  final double price;
  final String image;
  final String brand;

  Shoe({
    required this.name,
    required this.price,
    required this.image,
    required this.brand,
  });
}

class ProductPage extends StatefulWidget {
  final String? initialSearch;

  const ProductPage({super.key, this.initialSearch});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  final TextEditingController _searchController = TextEditingController();

  List<Shoe> _allShoes = [];
  List<Shoe> _filteredShoes = [];
  Map<String, bool> _favorites = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchShoes();
  }

  Future<void> _fetchShoes() async {
    await Future.delayed(const Duration(milliseconds: 500));

    final shoes = [
      
      Shoe(
          name: 'Nike Sports 302',
          price: 930.80,
          image: 'assets/images/n1.jpg',
          brand: "Nike"),
      Shoe(
          name: 'Nike Pegasus',
          price: 870.50,
          image: 'assets/images/n2.jpg',
          brand: "Nike"),
      Shoe(
          name: 'Nike Phantom',
          price: 910.20,
          image: 'assets/images/n3.jpg',
          brand: "Nike"),

      
      Shoe(
          name: 'Adidas ZX 500',
          price: 450.00,
          image: 'assets/images/a1.jpg',
          brand: "Adidas"),
      Shoe(
          name: 'Adidas UltraBoost',
          price: 520.50,
          image: 'assets/images/a2.jpg',
          brand: "Adidas"),
      Shoe(
          name: 'Adidas NMD R1',
          price: 490.00,
          image: 'assets/images/a3.jpg',
          brand: "Adidas"),

      
      Shoe(
          name: 'Puma Runner',
          price: 420.00,
          image: 'assets/images/p1.jpg',
          brand: "Puma"),
      Shoe(
          name: 'Puma Ignite',
          price: 490.80,
          image: 'assets/images/p2.jpg',
          brand: "Puma"),
      Shoe(
          name: 'Puma Street',
          price: 460.50,
          image: 'assets/images/p3.jpg',
          brand: "Puma"),

     
      Shoe(
          name: 'Fila Retro',
          price: 390.00,
          image: 'assets/images/f1.jpg',
          brand: "Fila"),
      Shoe(
          name: 'Fila Wave',
          price: 410.50,
          image: 'assets/images/f2.jpg',
          brand: "Fila"),
      Shoe(
          name: 'Fila Classic',
          price: 440.80,
          image: 'assets/images/f3.jpg',
          brand: "Fila"),
    ];

    setState(() {
      _allShoes = shoes;
      _filteredShoes = shoes;
      _isLoading = false;

      
      for (var shoe in shoes) {
        _favorites[shoe.name] = false;
      }

      
      if (widget.initialSearch != null && widget.initialSearch!.isNotEmpty) {
        _searchController.text = widget.initialSearch!;
        _filterShoes(widget.initialSearch!);
      }
    });
  }

  void _filterShoes(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredShoes = _allShoes;
      } else {
        _filteredShoes = _allShoes
            .where((shoe) =>
                shoe.name.toLowerCase().contains(query.toLowerCase()) ||
                shoe.brand.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        backgroundColor: Colors.pinkAccent,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  TextField(
                    controller: _searchController,
                    onChanged: _filterShoes,
                    decoration: InputDecoration(
                      hintText: 'Search shoes or brand...',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: _filteredShoes.isEmpty
                        ? const Center(child: Text('No shoes found'))
                        : GridView.builder(
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              childAspectRatio: 0.75,
                            ),
                            itemCount: _filteredShoes.length,
                            itemBuilder: (context, index) {
                              final shoe = _filteredShoes[index];
                              final isFav = _favorites[shoe.name] ?? false;

                              return Card(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    children: [
                                      Align(
                                        alignment: Alignment.topRight,
                                        child: GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              _favorites[shoe.name] =
                                                  !isFav;
                                            });
                                          },
                                          child: Icon(
                                            isFav
                                                ? Icons.favorite
                                                : Icons.favorite_border,
                                            color: isFav
                                                ? Colors.pink
                                                : Colors.grey,
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          child: Image.asset(
                                            shoe.image,
                                            fit: BoxFit.cover,
                                            width: double.infinity,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        shoe.name,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Text(
                                        shoe.brand,
                                        style: const TextStyle(
                                            color: Colors.grey, fontSize: 12),
                                      ),
                                      Text(
                                          "\$${shoe.price.toStringAsFixed(2)}"),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
    );
  }
}
