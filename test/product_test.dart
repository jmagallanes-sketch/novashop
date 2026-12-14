import 'package:flutter_test/flutter_test.dart';
import 'package:novashop/models/product.dart';

void main() {
  test('Convierte el precio entero y limpia el nombre', () {
    final p = Product.fromJson({'id': 1, 'title': ' Mochila ', 'price': 20});
    expect(p.price, 20.0);
    expect(p.title, 'Mochila');
  });

  test('Rechaza productos sin precio', () {
    expect(() => Product.fromJson({'id': 2, 'title': 'Bolso'}),
        throwsFormatException);
  });
}
