import 'dart:async';
import 'package:flutter/material.dart';
import '../models/order.dart';

class TrackingScreen extends StatefulWidget {
  final Order order;
  const TrackingScreen({super.key, required this.order});

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  late final Timer timer =
      Timer.periodic(const Duration(seconds: 5), (_) => setState(() {}));

  @override
  void initState() {
    super.initState();
    timer.isActive; // starts the lazy timer
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const steps = ['Order placed', 'Confirmed', 'Preparing', 'On the way', 'Delivered'];
    final order = widget.order;
    final current = order.liveStatus.index;
    final left = (order.eta.difference(DateTime.now()).inSeconds / 60).ceil();
    final color = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(title: const Text('Track your order')),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        const Text('Estimated arrival'),
        Text(TimeOfDay.fromDateTime(order.eta).format(context),
            style: Theme.of(context).textTheme.displaySmall),
        Text(left > 0 ? 'About $left min left' : 'Delivered'),
        const SizedBox(height: 12),
        LinearProgressIndicator(value: (current + 1) / steps.length, minHeight: 8),
        const SizedBox(height: 16),
        for (var i = 0; i < steps.length; i++)
          ListTile(
            leading: Icon(i <= current ? Icons.check_circle : Icons.radio_button_unchecked,
                color: color),
            title: Text(steps[i],
                style: TextStyle(fontWeight: i == current ? FontWeight.bold : null)),
          ),
        const Divider(),
        for (final item in order.items)
          Text('${item.quantity} × ${item.product.name}'),
        const SizedBox(height: 8),
        Text('To: ${order.deliveryAddress}'),
      ]),
    );
  }
}
