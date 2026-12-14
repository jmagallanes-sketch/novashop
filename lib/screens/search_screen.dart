import 'package:material_ui/material_ui.dart';
import '../models/product.dart';
import 'product_detail.dart';

class SearchScreen extends StatefulWidget {
  final List<Product> products;
  const SearchScreen({super.key, required this.products});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final form = GlobalKey<FormState>();
  String query = '';
  List<Product>? results;

  String normalize(String text) => text.trim().toLowerCase()
      .replaceAll('á', 'a').replaceAll('é', 'e').replaceAll('í', 'i')
      .replaceAll('ó', 'o').replaceAll('ú', 'u').replaceAll('ü', 'u');

  void search() {
    if (form.currentState?.validate() != true) return;
    FocusScope.of(context).unfocus();
    final term = normalize(query);
    setState(() {
      results = widget.products.where((product) =>
          normalize(product.title).contains(term) ||
          normalize(product.category).contains(term)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final matches = results;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buscar productos'),
        backgroundColor: const Color(0xFF10233E),
        foregroundColor: Colors.white,
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: Container(
          constraints: const BoxConstraints(maxWidth: 720),
          padding: const EdgeInsets.all(16),
          child: ListView(children: [
            Form(
              key: form,
              child: TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Nombre o categoría',
                  hintText: 'Ejemplo: camiseta o joyería',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
                textInputAction: TextInputAction.search,
                onFieldSubmitted: (_) => search(),
                onChanged: (value) {
                  query = value;
                  if (results != null) setState(() { results = null; });
                },
                validator: (value) {
                  final term = value?.trim() ?? '';
                  if (term.isEmpty) return 'Escribe un nombre o una categoría.';
                  if (term.length < 3) return 'Escribe al menos 3 caracteres.';
                  return null;
                },
              ),
            ),
            const SizedBox(height: 12),
            FilledButton(onPressed: search, child: const Text('Buscar')),
            const SizedBox(height: 20),
            if (matches != null) ...[
              Text(matches.isEmpty
                  ? 'Sin coincidencias. Prueba con otro nombre o categoría.'
                  : 'Resultados: ${matches.length}'),
              for (final product in matches)
                Card(
                  child: ListTile(
                    title: Text(product.title),
                    subtitle: Text('${product.category} · USD ${product.price.toStringAsFixed(2)}'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ProductDetail(product: product),
                      ),
                    ),
                  ),
                ),
            ],
          ]),
        ),
      ),
    );
  }
}
