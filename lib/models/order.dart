
import 'cart_item.dart';

enum OrderStatus {
  pending,
  confirmed,
  preparing,
  outForDelivery,
  delivered,
  cancelled,
}

class Order {
  final String id;
  final String customerId;
  final String storeId;
  final List<CartItem> items;
  final double totalPrice;
  final String deliveryAddress;
  final String paymentMethod;
  final OrderStatus status;
  final DateTime createdAt;

  final int etaMinutes;

  DateTime get eta => createdAt.add(Duration(minutes: etaMinutes));

  // Demo progress from elapsed time, until a real backend sends updates.
  OrderStatus get liveStatus {
    if (status == OrderStatus.cancelled) return status;
    final p = DateTime.now().difference(createdAt).inSeconds / (etaMinutes * 60);
    if (p >= 1) return OrderStatus.delivered;
    if (p >= .6) return OrderStatus.outForDelivery;
    if (p >= .15) return OrderStatus.preparing;
    if (p >= .05) return OrderStatus.confirmed;
    return OrderStatus.pending;
  }

  const Order({
    this.etaMinutes = 35,
    required this.id,
    required this.customerId,
    required this.storeId,
    required this.items,
    required this.totalPrice,
    required this.deliveryAddress,
    required this.paymentMethod,
    required this.status,
    required this.createdAt,
  });
}
