import 'package:material_ui/material_ui.dart';
import '../models/product.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final url = product.image;
    const placeholder = Icon(Icons.image_not_supported_outlined,
        size: 36, semanticLabel: 'Imagen no disponible');
    return Card(
      color: Colors.white,
      margin: EdgeInsets.zero,
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: Center(child: url == null ? placeholder : Image.network(
            url,
            fit: BoxFit.contain,
            excludeFromSemantics: true,
            errorBuilder: (context, error, stack) => placeholder,
          ))),
          const SizedBox(height: 14),
          Text(product.title, maxLines: 2, overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Text('\$${product.price.toStringAsFixed(2)}',
              style: const TextStyle(color: Color(0xFF00675E),
                  fontSize: 19, fontWeight: FontWeight.bold)),
        ]),
      ),
    );
  }
}
