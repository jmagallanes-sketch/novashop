import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/shop.dart';
import '../widgets/favorite_button.dart';
import 'product_detail.dart';

class SavedScreen extends StatelessWidget {
  final List<Product> products;
  final bool cart;
  const SavedScreen({super.key, required this.products, required this.cart});

  String money(int cents) => 'USD ${(cents / 100).toStringAsFixed(2)}';

  Future<void> confirmClear(BuildContext context, Shop shop) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: const Text('¿Vaciar el carrito?'),
        content: const Text('Tus favoritos se conservarán.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialog, false),
              child: const Text('Cancelar')),
          FilledButton(onPressed: () => Navigator.pop(dialog, true),
              child: const Text('Vaciar')),
        ],
      ),
    );
    if (confirmed == true) shop.clearCart();
  }

  @override
  Widget build(BuildContext context) {
    final shop = context.watch<Shop>();
    final items = products.where((p) =>
        cart ? shop.count(p.id) > 0 : shop.liked(p.id)).toList();
    final missing = shop.units - items.fold<int>(0, (n, p) => n + shop.count(p.id));
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF10233E),
        foregroundColor: Colors.white,
        title: Text(cart ? 'Carrito' : 'Favoritos'),
        actions: [
          if (cart && shop.units > 0)
            IconButton(tooltip: 'Vaciar carrito', icon: const Icon(Icons.delete_outline),
                onPressed: () => confirmClear(context, shop)),
        ],
      ),
      bottomNavigationBar: cart && items.isNotEmpty ? Material(
        color: Colors.white,
        child: SafeArea(top: false, child: Padding(
          padding: const EdgeInsets.all(18),
          child: Text('Total: ${money(shop.total(items))}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold,
                  color: Color(0xFF00675E))),
        )),
      ) : null,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: ListView(padding: const EdgeInsets.all(12), children: [
            if (cart && missing > 0)
              Text('Unidades fuera del catálogo: $missing. Se excluyen del total.'),
            if (items.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 48),
                child: Text(cart ? 'No hay productos disponibles en tu carrito.'
                    : 'Toca el corazón en el detalle de un producto para guardarlo.',
                    textAlign: TextAlign.center),
              ),
            for (final p in items)
              Card(child: Column(children: [
                ListTile(
                  title: Text(p.title),
                  subtitle: Text('USD ${p.price.toStringAsFixed(2)} por unidad'),
                  trailing: FavoriteButton(p.id),
                  onTap: () => Navigator.push(context, MaterialPageRoute<void>(
                    builder: (_) => ProductDetail(product: p),
                  )),
                ),
                if (cart)
                  Wrap(crossAxisAlignment: WrapCrossAlignment.center, children: [
                    IconButton(tooltip: 'Restar unidad', icon: const Icon(Icons.remove),
                        onPressed: () => shop.quantity(p.id, shop.count(p.id) - 1)),
                    Text('${shop.count(p.id)}'),
                    IconButton(tooltip: 'Sumar unidad', icon: const Icon(Icons.add),
                        onPressed: shop.count(p.id) >= 99 ? null
                            : () => shop.quantity(p.id, shop.count(p.id) + 1)),
                    Text(money(shop.subtotal(p))),
                    IconButton(tooltip: 'Eliminar producto', icon: const Icon(Icons.delete_outline),
                        onPressed: () => shop.quantity(p.id, 0)),
                  ]),
              ])),
          ]),
        ),
      ),
    );
  }
}
