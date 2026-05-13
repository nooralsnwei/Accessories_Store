import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_data.dart';
import '../widgets/product_itme.dart';
import '../providers/shop_provider.dart';
import 'cart_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> categories = [
    'الكل',
    'أقراط',
    'سلاسل',
    'أساور',
    'ساعات',
    'خواتم'
  ];
  String selectedCategory = 'الكل';

  @override
  Widget build(BuildContext context) {
    final store = Provider.of<ShopProvider>(context);

    final filteredProducts = selectedCategory == 'الكل'
        ? allProducts
        : allProducts.where((p) => p.category == selectedCategory).toList();

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Color(0xFFD4AF37)),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const FavoritesScreen()),
              );
            },
          ),
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_bag_outlined,
                    color: Color(0xFFD4AF37)),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CartScreen()),
                  );
                },
              ),
              if (store.cartItems.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(10)),
                    constraints:
                        const BoxConstraints(minWidth: 16, minHeight: 16),
                    child: Text(
                      '${store.cartItems.length}',
                      style: const TextStyle(
                          fontSize: 10,
                          color: Colors.white,
                          fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 20),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              children: [
                const Text('COLLECTION 2026',
                    style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFFD4AF37),
                        letterSpacing: 4)),
                const SizedBox(height: 15),
                const Text('متجر وهج للاكسسوارات',
                    style: TextStyle(
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
                        color: Colors.white)),
                const SizedBox(height: 40),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: categories.map((cat) {
                      bool isSelected = selectedCategory == cat;
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 25),
                        child: InkWell(
                          onTap: () => setState(() => selectedCategory = cat),
                          child: Column(
                            children: [
                              Text(cat,
                                  style: TextStyle(
                                      fontSize: 16,
                                      color: isSelected
                                          ? const Color(0xFFD4AF37)
                                          : Colors.white54,
                                      fontWeight: isSelected
                                          ? FontWeight.bold
                                          : FontWeight.w300)),
                              if (isSelected)
                                Container(
                                    margin: const EdgeInsets.only(top: 8),
                                    height: 1,
                                    width: 30,
                                    color: const Color(0xFFD4AF37)),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 50),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 0.75,
                crossAxisSpacing: 60,
                mainAxisSpacing: 60,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) =>
                    ProductItem(product: filteredProducts[index]),
                childCount: filteredProducts.length,
              ),
            ),
          ),
        ],
      ),
      // الشريط السفلي المبرمج للتنقل
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF121212),
        selectedItemColor: const Color(0xFFD4AF37),
        unselectedItemColor: Colors.white54,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const FavoritesScreen()),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CartScreen()),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'المفضلة'),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart), label: 'السلة'),
        ],
      ),
    );
  }
}
