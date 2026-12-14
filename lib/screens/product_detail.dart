import 'package:provider/provider.dart';
import '../providers/shop.dart';
import '../widgets/favorite_button.dart';
import 'package:material_ui/material_ui.dart';
import '../models/product.dart';

class ProductDetail extends StatelessWidget {
  final Product product;
  const ProductDetail({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final shop = context.watch<Shop>();
    final units = shop.count(product.id);
    final url = product.image;
    final rating = product.rating;
    const fallback = Icon(Icons.image_not_supported_outlined,
        size: 48, semanticLabel: 'Imagen no disponible');
    return Scaffold(
      appBar: AppBar(
        actions: [FavoriteButton(product.id)],
        title: const Text('Detalle del producto'),
        backgroundColor: const Color(0xFF10233E),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Card(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 230,
                      width: double.infinity,
                      child: url == null ? fallback : Image.network(
                        url,
                        fit: BoxFit.contain,
                        excludeFromSemantics: true,
                        errorBuilder: (context, error, stack) => fallback,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Wrap(spacing: 16, runSpacing: 8, children: [
                      if (product.category.isNotEmpty)
                        Text(product.category.toUpperCase()),
                      if (rating != null)
                        Text('★ ${rating.toStringAsFixed(1)} / 5'),
                    ]),
                    const SizedBox(height: 8),
                    Text(product.title, style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 12),
                    Text('USD ${product.price.toStringAsFixed(2)}',
                      style: const TextStyle(color: Color(0xFF00675E),
                          fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: units >= 99 ? null : () {
                        shop.quantity(product.id, shop.count(product.id) + 1);
                      },
                      icon: const Icon(Icons.add_shopping_cart),
                      label: Text(units == 0 ? 'Agregar al carrito'
                          : units == 99 ? 'Máximo de 99 unidades'
                          : 'Agregar otra unidad (en carrito: $units)'),
                    ),
                    const Divider(height: 32),
                    const Text('Descripción', style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text(product.description.isEmpty
                        ? 'Descripción no disponible.'
                        : product.description),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
