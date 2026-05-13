import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/shop_provider.dart';
import '../widgets/product_itme.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = Provider.of<ShopProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        title: const Text('قائمة الأمنيات',
            style: TextStyle(color: Color(0xFFD4AF37), letterSpacing: 2)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFFD4AF37)),
      ),
      body: store.favoriteItems.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, color: Colors.white24, size: 80),
                  SizedBox(height: 20),
                  Text('لا توجد منتجات في المفضلة بعد',
                      style: TextStyle(color: Colors.white54, fontSize: 18)),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(40),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, // الحفاظ على تنسيق 3 فوق 3
                childAspectRatio: 0.75,
                crossAxisSpacing: 40,
                mainAxisSpacing: 40,
              ),
              itemCount: store.favoriteItems.length,
              itemBuilder: (context, index) {
                return ProductItem(product: store.favoriteItems[index]);
              },
            ),
    );
  }
}
