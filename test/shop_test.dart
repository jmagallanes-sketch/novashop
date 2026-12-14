import 'package:flutter_test/flutter_test.dart';
import 'package:novashop/models/product.dart';
import 'package:novashop/providers/shop.dart';

void main() {
  const a = Product(id: 1, title: 'A', price: 22.30);
  const b = Product(id: 2, title: 'B', price: 9.99);

  test('Restaura favoritos y cantidades respetando el último cambio', () async {
    String? raw;
    final shop = Shop((value) async { raw = value; });
    shop.toggle(1);
    shop.quantity(1, 1);
    shop.quantity(1, 2);
    shop.quantity(2, 1);
    await shop.pending;
    final reopened = Shop((_) async {})..restore(raw);
    expect(reopened.liked(1), isTrue);
    expect(reopened.units, 3);
    expect(reopened.total([a, b]), 5459);
    reopened.quantity(1, 0);
    expect(reopened.total([a, b]), 999);
    reopened.clearCart();
    expect(reopened.units, 0);
    expect(reopened.liked(1), isTrue);
    reopened.toggle(1);
    expect(reopened.liked(1), isFalse);
    await reopened.pending;
  });

  test('Avisa si falla el guardado y vuelve a intentar al modificar', () async {
    var fail = true;
    final shop = Shop((_) async {
      if (fail) throw StateError('Sin espacio');
    });
    shop.toggle(1);
    await shop.pending;
    expect(shop.storageError, isTrue);
    fail = false;
    shop.quantity(2, 3);
    await shop.pending;
    expect(shop.storageError, isFalse);
    expect(shop.liked(1), isTrue);
  });
}
