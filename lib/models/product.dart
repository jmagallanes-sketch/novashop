class Product {
  final int id;
  final String title;
  final double price;

  final String? image;

  const Product({
    required this.id,
    required this.title,
    required this.price,
    this.image,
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
    return Product(
      id: id,
      title: title.trim(),
      price: price.toDouble(),
      image: image is String && image.startsWith('https://') ? image : null,
    );
  }
}
