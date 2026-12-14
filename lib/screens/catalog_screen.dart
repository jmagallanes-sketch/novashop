import 'package:provider/provider.dart';
import '../providers/shop.dart';
import 'saved_screen.dart';
import 'search_screen.dart';
import 'product_detail.dart';
import 'package:material_ui/material_ui.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

class CatalogScreen extends StatefulWidget {
  final Future<List<Product>> Function() load;
  const CatalogScreen({super.key, required this.load});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  // Conserva la petición aunque cambie el tamaño de la ventana.
  late Future<List<Product>> products = widget.load();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF10233E),
        foregroundColor: Colors.white,
        leading: const Icon(Icons.shopping_bag_outlined, color: Color(0xFF62E7D3)),
        titleSpacing: 0,
        title: const Text('NovaShop', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: FutureBuilder<List<Product>>(
        future: products,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          final items = snapshot.data ?? <Product>[];
          if (snapshot.hasError || items.isEmpty) {
            return Center(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Text(snapshot.hasError
                    ? 'No se pudo cargar el catálogo.'
                    : 'Por ahora no hay productos.'),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: () => setState(() { products = widget.load(); }),
                  child: const Text('Reintentar'),
                ),
              ]),
            );
          }
          final units = context.watch<Shop>().units;
          void open(bool cart) {
            Navigator.of(context).push(MaterialPageRoute<void>(
              builder: (_) => SavedScreen(products: items, cart: cart),
            ));
          }

          return Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1120),
              child: Column(children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(children: [
                    const Expanded(child: Text('Catálogo',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),
                    Text('${items.length} · USD'),
                    IconButton(
                      tooltip: 'Buscar productos',
                      icon: const Icon(Icons.search),
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => SearchScreen(products: items),
                        ),
                      ),
                    ),
                  ]),
                ),
                Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                  TextButton.icon(
                    onPressed: () => open(false),
                    icon: const Icon(Icons.favorite_border),
                    label: const Text('Favoritos'),
                  ),
                  TextButton.icon(
                    onPressed: () => open(true),
                    icon: const Icon(Icons.shopping_cart_outlined),
                    label: Text('Carrito ($units)'),
                  ),
                ]),
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 275,
                      mainAxisExtent: 295,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemCount: items.length,
                    itemBuilder: (context, i) => InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => ProductDetail(product: items[i]),
                        ),
                      ),
                      child: ProductCard(product: items[i]),
                    ),
                  ),
                ),
              ]),
            ),
          );
        },
      ),
    );
  }
}
