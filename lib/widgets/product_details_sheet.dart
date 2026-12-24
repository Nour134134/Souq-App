import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/cart_service.dart';
import '../services/store_service.dart';

void showProductDetails(
    BuildContext context, Product product, CartService cartService) {
  var quantity = 1;
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (sheetContext) => StatefulBuilder(
      builder: (context, setState) => SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(product.imagePath,
                height: 220,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) =>
                    const SizedBox(height: 160, child: Icon(Icons.fastfood, size: 80))),
            const SizedBox(height: 16),
            Text(product.name, style: Theme.of(context).textTheme.headlineSmall),
            Text('${StoreService().getStoreById(product.storeId)?.name ?? ''}, '
                '${product.price.toStringAsFixed(0)} EGP'),
            const SizedBox(height: 8),
            Text('Description', style: Theme.of(context).textTheme.titleMedium),
            Text(product.description),
            const SizedBox(height: 16),
            Text('Product details', style: Theme.of(context).textTheme.titleMedium),
            for (final d in product.details.entries)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  SizedBox(width: 110, child: Text(d.key)),
                  Expanded(child: Text(d.value)),
                ]),
              ),
            const SizedBox(height: 16),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              IconButton.outlined(
                icon: const Icon(Icons.remove),
                onPressed: quantity > 1 ? () => setState(() => quantity--) : null,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text('$quantity', style: Theme.of(context).textTheme.titleLarge),
              ),
              IconButton.outlined(
                icon: const Icon(Icons.add),
                onPressed: () => setState(() => quantity++),
              ),
            ]),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: product.isAvailable
                  ? () {
                      for (var i = 0; i < quantity; i++) {
                        cartService.addToCart(product);
                      }
                      Navigator.pop(sheetContext);
                    }
                  : null,
              child: Text(product.isAvailable
                  ? 'Add to cart   ${(product.price * quantity).toStringAsFixed(0)} EGP'
                  : 'Unavailable'),
            ),
          ],
        ),
      ),
    ),
  );
}
