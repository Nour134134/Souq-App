import '../services/profile_service.dart';
import 'tracking_screen.dart';

import 'package:flutter/material.dart';

import '../services/cart_service.dart';
import '../services/order_service.dart';

class CheckoutScreen extends StatefulWidget {
  final String customerId;
  final CartService cartService;
  final OrderService orderService;

  const CheckoutScreen({
    super.key,
    required this.customerId,
    required this.cartService,
    required this.orderService,
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final TextEditingController addressController =
  TextEditingController();

  String paymentMethod = 'Cash on Delivery';

  @override
  void initState() {
    super.initState();
    userDoc().get().then((d) {
      if (mounted && addressController.text.isEmpty) {
        addressController.text = d.data()?['address'] ?? '';
      }
    }).ignore();
  }

  @override
  void dispose() {
    addressController.dispose();
    super.dispose();
  }

  void placeOrder() {
    if (addressController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter your delivery address.'),
        ),
      );
      return;
    }

    try {
      final order = widget.orderService.createOrder(
        customerId: widget.customerId,
        deliveryAddress: addressController.text.trim(),
        paymentMethod: paymentMethod,
        cartService: widget.cartService,
      );

      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (_) => TrackingScreen(order: order)));
    } catch (error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            error.toString().replaceFirst('Exception: ', ''),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Delivery Address',
              style: Theme.of(context).textTheme.titleLarge,
            ),

            const SizedBox(height: 12),

            TextField(
              controller: addressController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Enter your full address...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
            ),

            const SizedBox(height: 30),

            Text(
              'Payment Method',
              style: Theme.of(context).textTheme.titleLarge,
            ),

            const SizedBox(height: 10),

            RadioGroup<String>(
              groupValue: paymentMethod,
              onChanged: (value) {
                setState(() {
                  paymentMethod = value!;
                });
              },
              child: const Column(
                children: [
                  RadioListTile<String>(
                    title: Text('Cash on Delivery'),
                    value: 'Cash on Delivery',
                  ),
                  RadioListTile<String>(
                    title: Text('Card on delivery'),
                    value: 'Card on delivery',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            Text('Subtotal: ${widget.cartService.totalPrice.toStringAsFixed(0)} EGP. '
                'Delivery fee is added unless the subtotal is 300 EGP or more.'),
            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: placeOrder,
                child: const Text('Place Order'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
