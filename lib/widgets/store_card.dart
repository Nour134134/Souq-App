
import 'package:flutter/material.dart';
import '../models/store.dart';
import 'favourite_button.dart';

class StoreCard extends StatelessWidget {
  final Store store;
  final VoidCallback onTap;

  const StoreCard({
    super.key,
    required this.store,
    required this.onTap,
  });

  Widget _fallbackImage() {
    return const Center(
      child: Icon(
        Icons.store,
        size: 45,
        color: Color(0xFF252525),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(12),
                ),
                clipBehavior: Clip.antiAlias,
                child: store.image.isEmpty
                    ? _fallbackImage()
                    : Image.asset(
                  store.image,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return _fallbackImage();
                  },
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      store.name,
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium,
                    ),

                    const SizedBox(height: 6),

                    Text(store.category),

                    const SizedBox(height: 6),

                    Row(
                      children: [
                        const Icon(
                          Icons.star,
                          color: Color(0xFFFFC83D),
                          size: 18,
                        ),
                        const SizedBox(width: 4),
                        Text(store.rating.toString()),

                        const SizedBox(width: 12),

                        Flexible(
                          child: Text(store.deliveryTime),
                        ),
                      ],
                    ),

                    const SizedBox(height: 4),

                    Text(
                      'Delivery: ${store.deliveryFee} EGP',
                    ),
                  ],
                ),
              ),
              FavouriteButton(storeId: store.id),
            ],
          ),
        ),
      ),
    );
  }
}
