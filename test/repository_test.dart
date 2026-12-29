import 'package:flutter_test/flutter_test.dart';
import 'package:trivia_books/data/catalog_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('repository loads the bundled catalog', () async {
    final catalog = await CatalogRepository().load();
    expect(catalog.authors, isNotEmpty);
    expect(catalog.authors.any((author) => author.id == 'zafon'), isTrue);
  });
}
