import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:novashop/main.dart';
import 'package:novashop/models/product.dart';

void main() {
  testWidgets('Comparte favoritos y carrito entre pantallas', (tester) async {
    await tester.pumpWidget(NovaShop(load: () async => [
      const Product(id: 1, title: 'Bolso', price: 22.30),
    ]));
    await tester.pumpAndSettle();
    Future<void> pulsar(Finder target) async {
      await tester.ensureVisible(target);
      await tester.pumpAndSettle();
      await tester.tap(target);
      await tester.pumpAndSettle();
    }

    await pulsar(find.text('Bolso'));
    await pulsar(find.byTooltip('Guardar en favoritos'));
    await pulsar(find.text('Agregar al carrito'));
    await pulsar(find.byType(BackButton));
    await pulsar(find.text('Favoritos'));
    expect(find.text('Bolso'), findsOneWidget);
    await pulsar(find.byTooltip('Quitar de favoritos'));
    expect(find.text('Bolso'), findsNothing);
    await pulsar(find.byType(BackButton));
    await pulsar(find.text('Carrito (1)'));
    await pulsar(find.byTooltip('Sumar unidad'));
    expect(find.text('Total: USD 44.60'), findsOneWidget);
    await pulsar(find.byTooltip('Eliminar producto'));
    expect(find.text('Bolso'), findsNothing);
  });
}
