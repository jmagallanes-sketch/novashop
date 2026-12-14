class Product {
  final int id;
  final String title;
  final double price;

  const Product({required this.id, required this.title, required this.price});

  factory Product.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final title = json['title'];
    final price = json['price'];
    if (id is! int || title is! String || title.trim().isEmpty ||
        price is! num || !price.isFinite || price < 0) {
      throw const FormatException('Datos de producto inválidos');
    }
    return Product(id: id, title: title.trim(), price: price.toDouble());
  }
}
