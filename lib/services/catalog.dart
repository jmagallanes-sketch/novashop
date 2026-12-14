import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

import 'catalog_es.dart';

Future<List<Product>> fetchProducts() async {
  final url = Uri.https('fakestoreapi.com', '/products');
  final response = await http.get(url).timeout(const Duration(seconds: 15));
  if (response.statusCode != 200) {
    throw http.ClientException('HTTP ${response.statusCode}', url);
  }
  final data = jsonDecode(utf8.decode(response.bodyBytes));
  if (data is! List) throw const FormatException('Se esperaba una lista');
  return data.map((item) {
    if (item is! Map<String, dynamic>) {
      throw const FormatException('Se esperaba un producto');
    }
    return Product.fromJson(enEspanol(item));
  }).toList();
}
