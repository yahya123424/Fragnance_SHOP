import '../models/product.dart';

class ProductService {
  static final ProductService _instance = ProductService._internal();
  factory ProductService() => _instance;
  ProductService._internal();

  final List<Product> _products = [
    Product(
      id: '1',
      name: 'Noir Extreme',
      description: 'A bold and seductive fragrance with notes of vanilla, sandalwood, and cardamom.',
      price: 14999.00,
      brand: 'Tom Ford',
      category: 'Men',
      images: ['https://coresg-normal.trae.ai/api/ide/v1/text_to_image?prompt=luxury%20perfume%20bottle%20dark%20background&image_size=square'],
      stock: 50,
      rating: 4.8,
      reviewCount: 124,
      notes: ['Vanilla', 'Sandalwood', 'Cardamom'],
    ),
    Product(
      id: '2',
      name: 'La Vie Est Belle',
      description: 'A joyful and feminine fragrance with notes of iris, jasmine, and patchouli.',
      price: 11499.00,
      brand: 'Lancôme',
      category: 'Women',
      images: ['https://coresg-normal.trae.ai/api/ide/v1/text_to_image?prompt=elegant%20perfume%20bottle%20pink%20design&image_size=square'],
      stock: 75,
      rating: 4.7,
      reviewCount: 256,
      notes: ['Iris', 'Jasmine', 'Patchouli'],
    ),
    Product(
      id: '3',
      name: 'Sauvage',
      description: 'A fresh and powerful fragrance with notes of bergamot, pepper, and ambroxan.',
      price: 13799.00,
      brand: 'Dior',
      category: 'Men',
      images: ['https://coresg-normal.trae.ai/api/ide/v1/text_to_image?prompt=modern%20men%20perfume%20bottle&image_size=square'],
      stock: 30,
      rating: 4.9,
      reviewCount: 389,
      notes: ['Bergamot', 'Pepper', 'Ambroxan'],
    ),
    Product(
      id: '4',
      name: 'Chanel No 5',
      description: 'The iconic and timeless fragrance with notes of jasmine, rose, and vanilla.',
      price: 17249.00,
      brand: 'Chanel',
      category: 'Women',
      images: ['https://coresg-normal.trae.ai/api/ide/v1/text_to_image?prompt=classic%20chanel%20perfume%20bottle&image_size=square'],
      stock: 25,
      rating: 4.8,
      reviewCount: 512,
      notes: ['Jasmine', 'Rose', 'Vanilla'],
    ),
    Product(
      id: '5',
      name: 'Acqua di Parma',
      description: 'A fresh and citrusy fragrance with notes of bergamot, lemon, and cedar.',
      price: 12649.00,
      brand: 'Acqua di Parma',
      category: 'Unisex',
      images: ['https://coresg-normal.trae.ai/api/ide/v1/text_to_image?prompt=fresh%20citrus%20perfume%20bottle&image_size=square'],
      stock: 60,
      rating: 4.6,
      reviewCount: 178,
      notes: ['Bergamot', 'Lemon', 'Cedar'],
    ),
  ];

  List<Product> get allProducts => List.unmodifiable(_products);

  List<Product> getProductsByCategory(String category) {
    return _products.where((p) => p.category == category).toList();
  }

  Product? getProductById(String id) {
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }

  List<Product> searchProducts(String query) {
    final lowerQuery = query.toLowerCase();
    return _products.where((p) =>
      p.name.toLowerCase().contains(lowerQuery) ||
      p.brand.toLowerCase().contains(lowerQuery) ||
      p.description.toLowerCase().contains(lowerQuery)
    ).toList();
  }

  void addProduct(Product product) {
    _products.add(product);
  }

  void updateProduct(Product product) {
    final index = _products.indexWhere((p) => p.id == product.id);
    if (index != -1) {
      _products[index] = product;
    }
  }

  void deleteProduct(String id) {
    _products.removeWhere((p) => p.id == id);
  }
}
