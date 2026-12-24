import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});
  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _email = TextEditingController();
  final _auth = AuthService();
  bool _loading = false;

  @override
  void dispose() { _email.dispose(); super.dispose(); }

  Future<void> _sendLink() async {
    if (_email.text.trim().isEmpty || !_email.text.contains('@')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid email address.')));
      return;
    }
    setState(() => _loading = true);
    try {
      await _auth.sendPasswordReset(email: _email.text);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('If the account exists, a password reset email has been sent.')));
        Navigator.pop(context);
      }
    } on FirebaseAuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.message ?? 'Unable to send reset email.')));
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Forgot password')),
    body: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const SizedBox(height: 20),
        const Icon(Icons.mark_email_unread_outlined, size: 60, color: Color(0xFF252525)),
        const SizedBox(height: 20),
        const Text('Reset your password',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        const Text('Enter the email address linked to your Souq account. We will send you a reset link.',
          textAlign: TextAlign.center),
        const SizedBox(height: 24),
        TextField(controller: _email, keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(labelText: 'Email address',
            prefixIcon: Icon(Icons.email_outlined))),
        const SizedBox(height: 18),
        FilledButton(onPressed: _loading ? null : _sendLink,
          style: FilledButton.styleFrom(backgroundColor: const Color(0xFF252525)),
          child: _loading ? const CircularProgressIndicator() : const Text('Send reset link')),
      ]),
    ),
  );
}
