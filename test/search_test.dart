import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:novashop/main.dart';
import 'package:novashop/models/product.dart';

void main() {
  testWidgets('Valida la búsqueda y abre una coincidencia sin tilde', (tester) async {
    await tester.pumpWidget(NovaShop(load: () async => [
      const Product(id: 5, title: 'Pulsera', category: 'Joyería', price: 20),
      const Product(id: 1, title: 'Mochila', category: 'Ropa', price: 10),
    ]));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Buscar productos'));
    await tester.pumpAndSettle();

    Future<void> buscar(String texto) async {
      await tester.enterText(find.byType(TextFormField), texto);
      await tester.tap(find.text('Buscar'));
      await tester.pumpAndSettle();
    }

    await buscar('   ');
    expect(find.text('Escribe un nombre o una categoría.'), findsOneWidget);
    await buscar('ab');
    expect(find.text('Escribe al menos 3 caracteres.'), findsOneWidget);
    await buscar('reloj');
    expect(find.textContaining('Sin coincidencias'), findsOneWidget);
    await buscar('  JOYERIA ');
    expect(find.text('Resultados: 1'), findsOneWidget);
    expect(find.text('Mochila'), findsNothing);
    await tester.tap(find.text('Pulsera'));
    await tester.pumpAndSettle();
    expect(find.text('Detalle del producto'), findsOneWidget);
  });
}
