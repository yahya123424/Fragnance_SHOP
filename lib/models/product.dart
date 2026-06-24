class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String brand;
  final String category;
  final List<String> images;
  final int stock;
  final double rating;
  final int reviewCount;
  final List<String>? notes;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.brand,
    required this.category,
    required this.images,
    required this.stock,
    required this.rating,
    required this.reviewCount,
    this.notes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'brand': brand,
      'category': category,
      'images': images,
      'stock': stock,
      'rating': rating,
      'reviewCount': reviewCount,
      'notes': notes,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
      price: map['price'] as double,
      brand: map['brand'] as String,
      category: map['category'] as String,
      images: List<String>.from(map['images'] as List),
      stock: map['stock'] as int,
      rating: map['rating'] as double,
      reviewCount: map['reviewCount'] as int,
      notes: map['notes'] != null ? List<String>.from(map['notes'] as List) : null,
    );
  }
}
