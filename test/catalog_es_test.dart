import 'package:flutter_test/flutter_test.dart';
import 'package:novashop/services/catalog_es.dart';

void main() {
  test('Hay fichas para los veinte productos', () {
    for (var id = 1; id <= 20; id++) {
      final ficha = enEspanol({'id': id});
      expect(ficha['title'], isNot(startsWith('Producto n.º')));
      expect(ficha['description'], isNot('Descripción no disponible.'));
    }
  });

  test('Traduce la camiseta y conserva el precio de la API', () {
    final ficha = enEspanol({
      'id': 2, 'category': "men's clothing", 'price': 22.30,
    });
    expect(ficha['category'], 'Ropa de hombre');
    expect(ficha['title'], contains('Camiseta'));
    expect(ficha['price'], 22.30);
  });

  test('Usa texto en español para un identificador desconocido', () {
    final ficha = enEspanol({'id': 101, 'title': 'New item'});
    expect(ficha['title'], 'Producto n.º 101');
    expect(ficha['description'], 'Descripción no disponible.');
  });
}
