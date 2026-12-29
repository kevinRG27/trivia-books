import 'package:flutter_test/flutter_test.dart';
import 'package:trivia_books/data/catalog_repository.dart';
import 'package:trivia_books/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('home shows play and privacy actions', (tester) async {
    await tester.pumpWidget(TriviaBooksApp(repository: CatalogRepository()));
    await tester.runAsync(() async {
      await Future<void>.delayed(const Duration(milliseconds: 50));
    });
    await tester.pump();

    expect(find.text('TRIVIA BOOKS'), findsOneWidget);
    expect(find.text('INICIAR'), findsOneWidget);
    expect(find.text('Privacidad'), findsOneWidget);

    await tester.tap(find.text('INICIAR'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('AUTORES'), findsOneWidget);
    expect(find.text('Gabriel García Márquez'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Carlos Ruiz Zafón'), 300);
    expect(find.text('Carlos Ruiz Zafón'), findsOneWidget);
  });
}
