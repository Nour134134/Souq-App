import '../models/cart_item.dart';
import 'product_service.dart';
import 'profile_service.dart';

import '../models/order.dart';
import '../services/cart_service.dart';
import 'store_service.dart';

class OrderService {
  // Stores all orders created during the app session.
  static final List<Order> _orders = [];

  Future<void> load(String customerId) async {
    final saved = await userDoc().collection('orders').orderBy('createdAt').get();
    final orders = saved.docs.map((doc) {
      final d = doc.data();
      final products = ProductService().getProductsByStore(d['storeId']);
      return Order(
        id: doc.id,
        customerId: customerId,
        storeId: d['storeId'],
        items: [
          for (final e in (d['items'] as Map).entries)
            for (final p in products.where((p) => p.id == e.key))
              CartItem(product: p, quantity: e.value as int),
        ],
        totalPrice: (d['total'] as num).toDouble(),
        deliveryAddress: d['address'],
        paymentMethod: d['payment'],
        etaMinutes: d['eta'],
        status: OrderStatus.pending,
        createdAt: DateTime.fromMillisecondsSinceEpoch(d['createdAt']),
      );
    }).toList();
    _orders
      ..clear()
      ..addAll(orders);
  }

  // Returns all orders.
  List<Order> get orders => List.unmodifiable(_orders);

  // Returns orders belonging to a specific customer.
  List<Order> getOrdersForCustomer(String customerId) {
    return _orders
        .where((order) => order.customerId == customerId)
        .toList()
        .reversed
        .toList();
  }

  // Creates a new order.
  Order createOrder({
    required String customerId,
    required String deliveryAddress,
    required String paymentMethod,
    required CartService cartService,
  }) {
    if (cartService.items.isEmpty) {
      throw Exception('Your cart is empty.');
    }

    // Get the store ID from the first product.
    final storeId = cartService.items.first.product.storeId;

    // Check whether all products belong to the same store.
    final hasDifferentStores = cartService.items.any(
          (item) => item.product.storeId != storeId,
    );

    if (hasDifferentStores) {
      throw Exception(
        'Please order from one store at a time.',
      );
    }

    // Create the order.
    final order = Order(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      customerId: customerId,
      storeId: storeId,
      items: List.unmodifiable(cartService.items),
      // Free delivery from 300 EGP.
      totalPrice: cartService.totalPrice +
          (cartService.totalPrice >= 300
              ? 0
              : StoreService().getStoreById(storeId)?.deliveryFee ?? 0),
      deliveryAddress: deliveryAddress,
      paymentMethod: paymentMethod,
      status: OrderStatus.pending,
      createdAt: DateTime.now(),
      // Upper end of the store's range, e.g. "25-35 min" gives 35.
      etaMinutes: int.tryParse(RegExp(r'(\d+)\s*min')
              .firstMatch(StoreService().getStoreById(storeId)?.deliveryTime ?? '')?.group(1) ?? '') ?? 35,
    );

    // Save the order in our list.
    _orders.add(order);
    userDoc().collection('orders').doc(order.id).set({
      'storeId': storeId,
      'total': order.totalPrice,
      'address': deliveryAddress,
      'payment': paymentMethod,
      'eta': order.etaMinutes,
      'createdAt': order.createdAt.millisecondsSinceEpoch,
      'items': {for (final i in order.items) i.product.id: i.quantity},
    }).ignore();

    // Clear the cart after successful order creation.
    cartService.clearCart();

    return order;
  }
}
