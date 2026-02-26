class Product {
  final int id;
  final String name;
  final double price;
  final String description;
  final String emoji;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.emoji,
  });
}

class ProductsRepository {
  static const List<Product> _products = [
    Product(id: 1, name: 'Laptop Pro', price: 1299.99,
      description: 'Ordinateur portable haute performance avec ecran 15 pouces, 16GB RAM, 512GB SSD.',
      emoji: '💻'),
    Product(id: 2, name: 'Smartphone X', price: 799.99,
      description: 'Telephone dernier cri avec appareil photo 108MP, batterie 5000mAh.',
      emoji: '📱'),
    Product(id: 3, name: 'Casque Audio', price: 249.99,
      description: 'Casque sans fil avec reduction de bruit active, autonomie 30h.',
      emoji: '🎧'),
    Product(id: 4, name: 'Montre Connectee', price: 199.99,
      description: 'Montre intelligente avec suivi sante, GPS integre, etanche 50m.',
      emoji: '⌚'),
    Product(id: 5, name: 'Tablette Ultra', price: 599.99,
      description: 'Tablette 10 pouces, ecran AMOLED, stylet inclus, 256GB.',
      emoji: '📟'),
    Product(id: 6, name: 'Enceinte Bluetooth', price: 89.99,
      description: 'Enceinte portable waterproof, son 360 degres, 20h autonomie.',
      emoji: '🔊'),
    Product(id: 7, name: 'Clavier Mecanique', price: 149.99,
      description: 'Clavier gaming RGB, switches Cherry MX, repose-poignet inclus.',
      emoji: '⌨️'),
    Product(id: 8, name: 'Webcam HD', price: 79.99,
      description: 'Webcam 4K avec micro integre, autofocus, compatible tous OS.',
      emoji: '📷'),
  ];

  List<Product> getAll() => _products;

  Product? getById(int id) {
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }
}