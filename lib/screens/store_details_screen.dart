import '../widgets/product_details_sheet.dart';


import 'package:flutter/material.dart';

import '../models/store.dart';
import '../models/product.dart';
import '../services/product_service.dart';
import '../services/cart_service.dart';
import '../services/order_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'cart_screen.dart';
import '../widgets/favourite_button.dart';

class StoreDetailsScreen extends StatelessWidget {
  final Store store;
  final CartService cartService;

  StoreDetailsScreen({
    super.key,
    required this.store,
    required this.cartService,
  });

  final ProductService productService = ProductService();

  @override
  Widget build(BuildContext context) {
    final List<Product> products =
    productService.getProductsByStore(store.id);

    final sections = products.map((p) => p.category).toSet();
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(store.name), actions: [FavouriteButton(storeId: store.id)]),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Container(
          height: 150,
          color: Colors.white,
          padding: const EdgeInsets.all(16),
          child: Image.asset(store.image,
              errorBuilder: (_, __, ___) => const Icon(Icons.store, size: 70)),
        ),
        const SizedBox(height: 12),
        Text(store.name, style: text.headlineMedium),
        Text('⭐ ${store.rating}   🕒 ${store.deliveryTime}   🛵 ${store.deliveryFee} EGP'),
        for (final section in sections) ...[
          Padding(
            padding: const EdgeInsets.only(top: 24, bottom: 4),
            child: Text(section, style: text.titleLarge),
          ),
          for (final p in products.where((p) => p.category == section)) ...[
            ListTile(
              contentPadding: EdgeInsets.zero,
              onTap: () => showProductDetails(context, p, cartService),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(p.imagePath,
                    width: 64, height: 64, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(Icons.fastfood, size: 40)),
              ),
              title: Text(p.name),
              subtitle: Text('${p.description}\n${p.price.toStringAsFixed(0)} EGP'),
              trailing: IconButton.filled(
                style: IconButton.styleFrom(
                    backgroundColor: const Color(0xFFFFC83D), foregroundColor: const Color(0xFF252525)),
                icon: const Icon(Icons.add),
                onPressed: p.isAvailable ? () => cartService.addToCart(p) : null,
              ),
            ),
            const Divider(height: 1),
          ],
        ],
      ]),
      bottomNavigationBar: ListenableBuilder(
        listenable: cartService,
        builder: (context, _) => cartService.itemCount == 0
            ? const SizedBox.shrink()
            : SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: ElevatedButton(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(
                        builder: (_) => CartScreen(
                              cartService: cartService,
                              orderService: OrderService(),
                              customerId: FirebaseAuth.instance.currentUser!.uid,
                            ))),
                    child: Text('View cart (${cartService.itemCount})   ${cartService.totalPrice.toStringAsFixed(0)} EGP'),
                  ),
                ),
              ),
      ),
    );
  }
}
