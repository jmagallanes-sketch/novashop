import 'package:material_ui/material_ui.dart';
import 'models/product.dart';
import 'screens/catalog_screen.dart';
import 'services/catalog.dart';

void main() => runApp(const NovaShop());

class NovaShop extends StatelessWidget {
  final Future<List<Product>> Function() load;
  const NovaShop({super.key, this.load = fetchProducts});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: const Locale('es', 'EC'),
      supportedLocales: const [Locale('es', 'EC')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      title: 'NovaShop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF00796B),
        scaffoldBackgroundColor: const Color(0xFFF2F5F8),
      ),
      home: CatalogScreen(load: load),
    );
  }
}
