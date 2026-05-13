import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/shop_provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = Provider.of<ShopProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A), 
      appBar: AppBar(
        title: const Text('حقيبة التسوق',
            style: TextStyle(color: Color(0xFFD4AF37), letterSpacing: 2)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFFD4AF37)),
      ),
      body: store.cartItems.isEmpty
          ? const Center(
              child: Text('سلتك فارغة حالياً',
                  style: TextStyle(color: Colors.white54, fontSize: 18)),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: store.cartItems.length,
                    itemBuilder: (context, index) {
                      final item = store.cartItems[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10),
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFF1A1A1A),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: ListTile(
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.asset(item.imageUrl,
                                  width: 60, height: 60, fit: BoxFit.cover),
                            ),
                            title: Text(item.title,
                                style: const TextStyle(color: Colors.white)),
                            subtitle: Text('${item.price} ر.ي',
                                style:
                                    const TextStyle(color: Color(0xFFD4AF37))),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete_outline,
                                  color: Colors.redAccent),
                              onPressed: () {
                                store.removeFromCart(
                                    item); 
                              },
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                Container(
                  padding: const EdgeInsets.all(30),
                  decoration: const BoxDecoration(
                    color: Color(0xFF121212),
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(30)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('الإجمالي',
                              style: TextStyle(
                                  color: Colors.white54, fontSize: 18)),
                          Text(
                              '${store.cartItems.length * 5000} ر.ي', // مثال للحساب
                              style: const TextStyle(
                                  color: Color(0xFFD4AF37),
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFD4AF37),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15)),
                          ),
                          onPressed: () {

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text('تم تأكيد طلبك بنجاح!')),
                            );
                          },
                          child: const Text('إتمام عملية الشراء',
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
