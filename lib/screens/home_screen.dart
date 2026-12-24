
import 'package:flutter/material.dart';

import '../models/category.dart';
import '../services/cart_service.dart';
import '../services/order_service.dart';
import '../widgets/store_card.dart';
import '../models/store.dart';
import '../services/store_service.dart';
import '../services/profile_service.dart';
import 'store_details_screen.dart';
import 'settings_screen.dart';

import 'category_screen.dart';
import 'cart_screen.dart';
import 'order_history_screen.dart';
import 'favourites_screen.dart';

class HomeScreen extends StatefulWidget {
  final String customerId;
  final CartService cartService;
  final OrderService orderService;

  const HomeScreen({
    super.key,
    required this.customerId,
    required this.cartService,
    required this.orderService,
  });

  static const List<Category> categories = [
    Category(
      name: 'Restaurants',
      icon: Icons.restaurant,
      color: Color(0xFFFFC83D),
    ),
    Category(
      name: 'Groceries',
      icon: Icons.shopping_basket,
      color: Color(0xFF252525),
    ),
    Category(
      name: 'Pharmacies',
      icon: Icons.local_pharmacy,
      color: Color(0xFF252525),
    ),
  ];

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tab = 0;
  String query = '';
  final stores = StoreService().getAllStores();

  @override
  void initState() {
    super.initState();
    widget.orderService.load(widget.customerId).then((_) {
      if (mounted) setState(() {});
    }).ignore();
  }

  void open(Widget page) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => page));

  void openStore(Store s) =>
      open(StoreDetailsScreen(store: s, cartService: widget.cartService));

  Widget heading(String text) => Padding(
        padding: const EdgeInsets.only(top: 20, bottom: 10),
        child: Text(text, style: Theme.of(context).textTheme.titleLarge),
      );

  Widget banner(String title, String subtitle, Color color) => Container(
        width: 270,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(color: color.computeLuminance() > .5 ? const Color(0xFF252525) : Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
            Text(subtitle, style: TextStyle(color: color.computeLuminance() > .5 ? const Color(0xFF252525) : Colors.white)),
          ],
        ),
      );

  Widget row(List<Store> list) => SizedBox(
        height: 150,
        child: ListView(scrollDirection: Axis.horizontal, children: [
          for (final s in list)
            InkWell(
              onTap: () => openStore(s),
              child: SizedBox(
                width: 130,
                child: Column(children: [
                  Container(
                    height: 90,
                    width: 118,
                    color: Colors.white,
                    padding: const EdgeInsets.all(8),
                    child: Image.asset(s.image, errorBuilder: (_, __, ___) => const Icon(Icons.store)),
                  ),
                  Text(s.name, maxLines: 1, overflow: TextOverflow.ellipsis),
                  Text('⭐ ${s.rating}  ${s.deliveryTime}', style: const TextStyle(fontSize: 11)),
                ]),
              ),
            ),
        ]),
      );

  Widget home() {
    final found = stores.where((s) => s.name.toLowerCase().contains(query.toLowerCase())).toList();
    final top = [...stores]..sort((a, b) => b.rating.compareTo(a.rating));
    return Scaffold(
      appBar: AppBar(
        title: StreamBuilder(
          stream: userDoc().snapshots(),
          builder: (_, snap) => InkWell(
            onTap: () => setState(() => tab = 3),
            child: Text('Deliver to: ${snap.data?.data()?['address'] ?? 'add your address'}',
                style: const TextStyle(fontSize: 16)),
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'My Cart',
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () => open(CartScreen(
                cartService: widget.cartService,
                customerId: widget.customerId,
                orderService: widget.orderService)),
          ),
        ],
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        TextField(
          onChanged: (v) => setState(() => query = v),
          decoration: const InputDecoration(
              hintText: 'Search restaurants and stores',
              prefixIcon: Icon(Icons.search),
              filled: true,
              fillColor: Colors.white),
        ),
        if (query.isEmpty) ...[
          heading('Offers'),
          SizedBox(
            height: 120,
            child: ListView(scrollDirection: Axis.horizontal, children: [
              banner('Free delivery', 'On orders of 300 EGP or more', const Color(0xFFFFC83D)),
              banner('Pay your way', 'Cash or card on delivery', const Color(0xFF252525)),
            ]),
          ),
          heading('Categories'),
          Row(children: [
            for (final c in HomeScreen.categories)
              Expanded(
                child: TextButton(
                  onPressed: () => open(CategoryScreen(category: c, cartService: widget.cartService)),
                  child: Column(children: [Icon(c.icon, size: 34, color: const Color(0xFF252525)), Text(c.name)]),
                ),
              ),
          ]),
          heading('Top rated'),
          row(top.take(8).toList()),
          heading('Quick bites'),
          row(stores.where((s) => s.deliveryTime.startsWith('20')).toList()),
          heading('All stores'),
        ],
        if (found.isEmpty) const Text('No stores match your search.'),
        for (final s in found) StoreCard(store: s, onTap: () => openStore(s)),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: switch (tab) {
        0 => home(),
        1 => FavouritesScreen(cartService: widget.cartService),
        2 => OrderHistoryScreen(customerId: widget.customerId, orderService: widget.orderService),
        _ => const SettingsScreen(),
      },
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.favorite_border), label: 'Favourites'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: 'Orders'),
          NavigationDestination(icon: Icon(Icons.settings_outlined), label: 'Settings'),
        ],
      ),
    );
  }
}
