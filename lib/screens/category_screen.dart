
import 'package:flutter/material.dart';

import '../models/category.dart';
import '../models/store.dart';
import '../services/cart_service.dart';
import '../services/store_service.dart';
import '../widgets/store_card.dart';

import 'store_details_screen.dart';

class CategoryScreen extends StatelessWidget {
  final Category category;
  final CartService cartService;

  CategoryScreen({
    super.key,
    required this.category,
    required this.cartService,
  });

  final StoreService storeService = StoreService();

  @override
  Widget build(BuildContext context) {
    final List<Store> stores =
    storeService.getStoresByCategory(category.name);

    return Scaffold(
      appBar: AppBar(
        title: Text(category.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Explore ${category.name}',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: 8),
            const Text(
              'Choose a store to explore its products.',
            ),
            const SizedBox(height: 20),
            Expanded(
              child: stores.isEmpty
                  ? const Center(
                child: Text('No stores available yet.'),
              )
                  : ListView.builder(
                itemCount: stores.length,
                itemBuilder: (context, index) {
                  final store = stores[index];

                  return StoreCard(
                    store: store,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              StoreDetailsScreen(
                                store: store,
                                cartService: cartService,
                              ),
                        ),
                      );
                    },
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
