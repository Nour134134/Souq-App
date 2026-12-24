import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  // Login
  Future<UserCredential> signIn({
    required String email,
    required String password,
  }) async {
    return await _firebaseAuth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  // Register
  Future<UserCredential> signUp({
    required String name,
    required String phone,
    required String email,
    required String password,
    required String role,
  }) async {
    final credential =
    await _firebaseAuth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    await credential.user?.updateDisplayName(name.trim());

    // Not awaited: an offline write must not block sign up.
    FirebaseFirestore.instance.collection('users').doc(credential.user!.uid)
        .set({
      'name': name.trim(),
      'phone': phone.trim(),
      'role': role,
    }, SetOptions(merge: true))
        .ignore();

    return credential;
  }

  // Password reset
  Future<void> sendPasswordReset({
    required String email,
  }) async {
    await _firebaseAuth.sendPasswordResetEmail(
      email: email.trim(),
    );
  }

  // Logout
  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }
}
