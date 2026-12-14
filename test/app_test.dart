import 'package:flutter_test/flutter_test.dart';
import 'package:novashop/main.dart';

void main() {
  testWidgets('Muestra la identidad de la tienda', (tester) async {
    await tester.pumpWidget(const NovaShop());
    expect(find.text('NovaShop'), findsOneWidget);
  });
}
