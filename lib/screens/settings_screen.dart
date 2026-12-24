import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../services/profile_service.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  void say(BuildContext context, String text) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  Future<void> edit(BuildContext context, String key, String label, String value) async {
    var text = value;
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(label),
        content: TextFormField(initialValue: value, autofocus: true, onChanged: (v) => text = v),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(c, true), child: const Text('Save')),
        ],
      ),
    );
    if (ok != true) return;
    userDoc().set({key: text.trim()}, SetOptions(merge: true)).ignore();
    if (key == 'name') await FirebaseAuth.instance.currentUser!.updateDisplayName(text.trim());
  }

  Future<void> deleteAccount(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Delete account?'),
        content: const Text('Your profile and order history will be permanently removed.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Keep account')),
          TextButton(onPressed: () => Navigator.pop(c, true), child: const Text('Delete')),
        ],
      ),
    );
    if (ok != true) return;
    final user = FirebaseAuth.instance.currentUser!;
    final signedIn = user.metadata.lastSignInTime;
    // Check first, so data isn't removed if Firebase would refuse the deletion.
    if (signedIn == null || DateTime.now().difference(signedIn).inMinutes >= 5) {
      if (context.mounted) say(context, 'Log out, log in again, then delete your account.');
      return;
    }
    for (final d in (await userDoc().collection('orders').get()).docs) {
      await d.reference.delete();
    }
    await userDoc().delete();
    await user.delete();
  }

  @override
  Widget build(BuildContext context) {
    final email = FirebaseAuth.instance.currentUser?.email ?? '';
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: StreamBuilder(
        stream: userDoc().snapshots(),
        builder: (context, snap) {
          final data = snap.data?.data() ?? {};
          Widget field(String key, String label, IconData icon) => ListTile(
                leading: Icon(icon),
                title: Text(label),
                subtitle: Text(data[key] ?? 'Not set'),
                trailing: const Icon(Icons.edit_outlined),
                onTap: () => edit(context, key, label, data[key] ?? ''),
              );
          return ListView(children: [
            field('name', 'Name', Icons.person_outline),
            field('phone', 'Phone number', Icons.phone_outlined),
            field('address', 'Delivery address', Icons.location_on_outlined),
            ListTile(leading: const Icon(Icons.email_outlined), title: const Text('Email'), subtitle: Text(email)),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.lock_outline),
              title: const Text('Change password'),
              onTap: () async {
                await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
                if (context.mounted) say(context, 'Password reset email sent.');
              },
            ),
            const AboutListTile(
              icon: Icon(Icons.info_outline),
              applicationName: 'Souq',
              applicationVersion: '1.0.0',
              child: Text('About Souq'),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Log out'),
              onTap: () => FirebaseAuth.instance.signOut(),
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline),
              title: const Text('Delete account'),
              onTap: () => deleteAccount(context),
            ),
          ]);
        },
      ),
    );
  }
}
