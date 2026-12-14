import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:novashop/main.dart';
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
}
