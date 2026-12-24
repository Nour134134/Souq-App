import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../services/profile_service.dart';

/// Heart that saves a store to the signed-in user's favourites.
class FavouriteButton extends StatelessWidget {
  final String storeId;
  const FavouriteButton({super.key, required this.storeId});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: userDoc().snapshots(),
      builder: (context, snap) {
        final saved = (snap.data?.data()?['favourites'] as List?)?.contains(storeId) ?? false;
        return IconButton(
          tooltip: saved ? 'Remove from favourites' : 'Add to favourites',
          icon: Icon(saved ? Icons.favorite : Icons.favorite_border,
              color: saved ? Colors.red : null),
          onPressed: () => userDoc().set({
            'favourites': saved
                ? FieldValue.arrayRemove([storeId])
                : FieldValue.arrayUnion([storeId]),
          }, SetOptions(merge: true)).ignore(),
        );
      },
    );
  }
}
