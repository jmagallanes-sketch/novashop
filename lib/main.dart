import 'package:material_ui/material_ui.dart';

void main() => runApp(const NovaShop());

class NovaShop extends StatelessWidget {
  const NovaShop({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NovaShop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: const Color(0xFF00796B)),
      home: Scaffold(
        appBar: AppBar(title: const Text('NovaShop')),
        body: const Center(child: Text('Catálogo en preparación')),
      ),
    );
  }
}
