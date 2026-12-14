import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product.dart';

class Shop extends ChangeNotifier {
  static const key = 'novashop.v1';
  final Set<int> _favorites = {};
  final Map<int, int> _cart = {};
  final Future<void> Function(String) save;
  Future<void> _writes = Future.value();
  bool _closed = false;
  bool storageError = false;

  Shop(this.save);

  static Future<Shop> open() async {
    final shop = Shop((data) => SharedPreferencesAsync().setString(key, data));
    try {
      shop.restore(await SharedPreferencesAsync().getString(key));
    } catch (_) {
      shop.storageError = true;
    }
    return shop;
  }

  void restore(String? raw) {
    if (raw == null) return;
    final data = jsonDecode(raw) as Map<String, dynamic>;
    final ids = List<int>.from(data['favorites'] as List);
    final cart = <int, int>{};
    for (final item in (data['cart'] as Map).entries) {
      final id = int.tryParse(item.key.toString());
      final count = item.value;
      if (id != null && count is int && count > 0 && count <= 99) {
        cart[id] = count;
      }
    }
    _favorites..clear()..addAll(ids);
    _cart..clear()..addAll(cart);
  }

  bool liked(int id) => _favorites.contains(id);
  int count(int id) => _cart[id] ?? 0;
  int get units => _cart.values.fold<int>(0, (sum, n) => sum + n);
  int subtotal(Product p) => (p.price * 100).round() * count(p.id);
  int total(Iterable<Product> items) =>
      items.fold<int>(0, (sum, p) => sum + subtotal(p));

  void toggle(int id) {
    if (!_favorites.remove(id)) _favorites.add(id);
    _commit();
  }

  void quantity(int id, int value) {
    if (value < 0 || value > 99 || value == count(id)) return;
    if (value == 0) {
      _cart.remove(id);
    } else {
      _cart[id] = value;
    }
    _commit();
  }

  void clearCart() {
    _cart.clear();
    _commit();
  }

  Future<void> get pending => _writes;

  // Mantiene el orden si se pulsa varias veces antes de terminar el guardado.
  void _commit() {
    final raw = jsonEncode({
      'favorites': _favorites.toList(),
      'cart': _cart.map((id, n) => MapEntry(id.toString(), n)),
    });
    _writes = _writes.then((_) async {
      final previous = storageError;
      try {
        await save(raw);
        storageError = false;
      } catch (_) {
        storageError = true;
      }
      if (!_closed && previous != storageError) notifyListeners();
    });
    notifyListeners();
  }

  @override
  void dispose() {
    _closed = true;
    super.dispose();
  }
}
