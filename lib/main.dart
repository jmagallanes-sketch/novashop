import 'package:material_ui/material_ui.dart';
import 'models/product.dart';
import 'screens/catalog_screen.dart';
import 'services/catalog.dart';

import 'package:provider/provider.dart';
import 'providers/shop.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final shop = await Shop.open();
  runApp(NovaShop(shop: shop));
}

class NovaShop extends StatelessWidget {
  final Future<List<Product>> Function() load;
  final Shop? shop;
  const NovaShop({super.key, this.shop, this.load = fetchProducts});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<Shop>(
      create: (_) => shop ?? Shop((_) async {}),
      child: _app(),
    );
  }

  Widget _app() {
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
      builder: (context, child) => Column(children: [
        if (context.select<Shop, bool>((shop) => shop.storageError))
          const Material(
            color: Color(0xFFFFEBCC),
            child: SafeArea(bottom: false, child: Padding(
              padding: EdgeInsets.all(8),
              child: Text('Problema de almacenamiento. Los cambios podrían perderse al cerrar.'),
            )),
          ),
        Expanded(child: child!),
      ]),
      home: CatalogScreen(load: load),
    );
  }
}
