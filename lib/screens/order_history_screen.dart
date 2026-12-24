import 'tracking_screen.dart';

import 'package:flutter/material.dart';

import '../models/order.dart';
import '../services/order_service.dart';
import '../services/store_service.dart';

class OrderHistoryScreen extends StatefulWidget {
  final String customerId;
  final OrderService orderService;

  const OrderHistoryScreen({
    super.key,
    required this.customerId,
    required this.orderService,
  });

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> {
  /// Null shows orders from every store.
  String? storeFilter;
  late Future<void> loading = widget.orderService.load(widget.customerId);

  String storeName(String id) => StoreService().getStoreById(id)?.name ?? 'Store';

  String getStatusText(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.confirmed:
        return 'Confirmed';
      case OrderStatus.preparing:
        return 'Preparing';
      case OrderStatus.outForDelivery:
        return 'Out for Delivery';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }

  Color getStatusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return Colors.orange;
      case OrderStatus.confirmed:
        return Colors.blue;
      case OrderStatus.preparing:
        return Colors.deepPurple;
      case OrderStatus.outForDelivery:
        return Colors.teal;
      case OrderStatus.delivered:
        return Colors.green;
      case OrderStatus.cancelled:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: loading,
      builder: (context, snap) {
    final all = widget.orderService.getOrdersForCustomer(widget.customerId);
    final storeIds = all.map((o) => o.storeId).toSet();
    final customerOrders =
        all.where((o) => storeFilter == null || o.storeId == storeFilter).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Orders'),
      ),
      body: snap.connectionState != ConnectionState.done && all.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : snap.hasError && all.isEmpty
          ? Center(
              child: TextButton(
                onPressed: () => setState(() {
                  loading = widget.orderService.load(widget.customerId);
                }),
                child: const Text('Could not load your orders. Try again'),
              ),
            )
          : customerOrders.isEmpty
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.receipt_long_outlined,
              size: 70,
              color: Color(0xFF252525),
            ),
            SizedBox(height: 15),
            Text(
              'You have no orders yet.',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      )
          : Column(children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(children: [
            for (final id in [null, ...storeIds])
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(id == null ? 'All stores' : storeName(id)),
                  selected: storeFilter == id,
                  onSelected: (_) => setState(() => storeFilter = id),
                ),
              ),
          ]),
        ),
        Expanded(child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: customerOrders.length,
        itemBuilder: (context, index) {
          final order = customerOrders[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 15),
            child: InkWell(
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => TrackingScreen(order: order))),
              child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    storeName(order.storeId),
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium,
                  ),

                  const SizedBox(height: 10),

                  Text(order.items.map((i) => '${i.quantity} × ${i.product.name}').join(', ')),

                  const SizedBox(height: 8),

                  Text(
                    'Date: ${order.createdAt.day}/'
                        '${order.createdAt.month}/'
                        '${order.createdAt.year}',
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'Total: ${order.totalPrice.toStringAsFixed(2)} EGP',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF252525),
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text('Payment: ${order.paymentMethod}'),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      const Text('Status: '),
                      Text(
                        getStatusText(order.liveStatus),
                        style: TextStyle(
                          color: getStatusColor(order.liveStatus),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ));
        },
      )),
      ]),
    );
      },
    );
  }
}
