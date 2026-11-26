import 'package:flutter_test/flutter_test.dart';
import 'package:catalogo_astrofisico/main.dart';

void main() {
  testWidgets('Renderiza a tela inicial do Catálogo Astrofísico', (WidgetTester tester) async {
    await tester.pumpWidget(const AstroCatalogApp());
    expect(find.text('Catálogo Astrofísico'), findsOneWidget);
  });
}