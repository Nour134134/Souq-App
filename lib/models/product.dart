
class Product {
  final String id;
  final String storeId;
  final String name;
  final String description;
  final String image;
  final double price;
  final String category;
  final bool isAvailable;

  const Product({
    required this.id,
    required this.storeId,
    required this.name,
    required this.description,
    required this.image,
    required this.price,
    required this.category,
    this.isAvailable = true,
  });

  /// Pictures are named after the product, e.g. "Big Mac" is big-mac.png.
  String get imagePath {
    final slug = name
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-|-$'), '');
    return 'assets/images/products/$slug.png';
  }

  /// Extra information shown on the details sheet.
  Map<String, String> get details {
    final size = RegExp(r'(\d+(\.\d+)?\s?(kg|ml|L|mg)|\d+ Pack)\b').firstMatch(name)?.group(0);
    final note = switch (category) {
      'Fruits' || 'Vegetables' => 'Wash before eating. Keep cool and dry.',
      'Dairy' || 'Meat' => 'Keep refrigerated.',
      'Vitamins' || 'Medical Supplies' => 'Read the label. Ask a pharmacist if unsure.',
      'Skincare' || 'Baby Care' => 'For external use. Check the label before use.',
      _ => null,
    };
    return {
      'Category': category,
      if (size != null) 'Size': size,
      if (note != null) 'Good to know': note,
      'Availability': isAvailable ? 'In stock' : 'Unavailable',
    };
  }
}
