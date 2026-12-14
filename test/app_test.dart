import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:novashop/main.dart';
import 'package:novashop/widgets/product_card.dart';
import 'package:novashop/models/product.dart';

void main() {
  testWidgets('Muestra carga, error y precio después del reintento', (tester) async {
    var calls = 0;
    await tester.pumpWidget(NovaShop(load: () async {
      calls++;
      if (calls == 1) throw const FormatException('Respuesta inválida');
      return [const Product(id: 1, title: 'Mochila', price: 12.5)];
    }));
    expect(find.text('NovaShop'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.text('No se pudo cargar el catálogo.'), findsOneWidget);
    await tester.tap(find.text('Reintentar'));
    await tester.pumpAndSettle();
    expect(calls, 2);
    expect(find.text('Mochila'), findsOneWidget);
    expect(find.text(r'$12.50'), findsOneWidget);
  });

  testWidgets('Abre el producto y conserva el desplazamiento al volver', (tester) async {
    final items = List.generate(30, (i) => Product.fromJson({
      'id': i,
      'title': 'Artículo $i',
      'price': 14,
      'description': 'Descripción $i',
      'rating': {'rate': 4.5},
    }));
    await tester.pumpWidget(NovaShop(load: () async => items));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(GridView), const Offset(0, -320));
    await tester.pumpAndSettle();
    final target = find.byType(ProductCard).hitTestable().first;
    final title = tester.widgetList<Text>(
      find.descendant(of: target, matching: find.byType(Text)),
    ).first.data!;
    final position = tester.getTopLeft(find.text(title));
    await tester.tap(target);
    await tester.pumpAndSettle();
    expect(find.text('Descripción ${title.split(' ').last}'), findsOneWidget);
    expect(find.text('★ 4.5 / 5'), findsOneWidget);
    // Identifica la flecha por su tipo para admitir cualquier idioma.
    final volver = find.byType(BackButton);
    expect(volver, findsOneWidget);
    await tester.tap(volver);
    await tester.pumpAndSettle();
    expect(find.text('Detalle del producto'), findsNothing);
    expect(find.text('Catálogo'), findsOneWidget);
    expect(tester.getTopLeft(find.text(title)), position);
  });
}
