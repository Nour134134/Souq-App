import 'package:flutter/material.dart';

import '../services/cart_service.dart';
import '../services/profile_service.dart';
import '../services/store_service.dart';
import '../widgets/store_card.dart';
import 'store_details_screen.dart';

class FavouritesScreen extends StatelessWidget {
  final CartService cartService;
  const FavouritesScreen({super.key, required this.cartService});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favourites')),
      body: StreamBuilder(
        stream: userDoc().snapshots(),
        builder: (context, snap) {
          if (snap.hasError) {
            return const Center(child: Text('Could not load favourites. Check your connection.'));
          }
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final ids = (snap.data!.data()?['favourites'] as List?) ?? [];
          final stores = StoreService().getAllStores().where((s) => ids.contains(s.id)).toList();
          if (stores.isEmpty) {
            return const Center(child: Text('Tap the heart on a store to save it here.'));
          }
          return ListView(padding: const EdgeInsets.all(16), children: [
            for (final s in stores)
              StoreCard(
                key: ValueKey(s.id),
                store: s,
                onTap: () => Navigator.push(context, MaterialPageRoute(
                    builder: (_) => StoreDetailsScreen(store: s, cartService: cartService))),
              ),
          ]);
        },
      ),
    );
  }
}
