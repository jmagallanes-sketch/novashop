class Product {
  final int id;
  final String title;
  final double price;

  final String? image;
  final String description;
  final String category;
  final double? rating;

  const Product({
    required this.id,
    required this.title,
    required this.price,
    this.image,
    this.description = '',
    this.category = '',
    this.rating,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final title = json['title'];
    final price = json['price'];
    if (id is! int || title is! String || title.trim().isEmpty ||
        price is! num || !price.isFinite || price < 0) {
      throw const FormatException('Datos de producto inválidos');
    }
    final image = json['image'];
    final rating = json['rating'];
    final rate = rating is Map ? rating['rate'] : null;
    String field(String key) {
      final value = json[key];
      return value is String ? value.trim() : '';
    }

    return Product(
      description: field('description'),
      category: field('category'),
      rating: rate is num && rate >= 0 && rate <= 5 ? rate.toDouble() : null,
      id: id,
      title: title.trim(),
      price: price.toDouble(),
      image: image is String && image.startsWith('https://') ? image : null,
    );
  }
}
