
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'services/cart_service.dart';
import 'services/order_service.dart';

import 'screens/home_screen.dart';
import 'screens/login_screen.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  final CartService cartService = CartService();
  final OrderService orderService = OrderService();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (snapshot.hasData && snapshot.data != null) {
          final user = snapshot.data!;

          return HomeScreen(
            customerId: user.uid,
            cartService: cartService,
            orderService: orderService,
          );
        }

        return const LoginScreen();
      },
    );
  }
}
