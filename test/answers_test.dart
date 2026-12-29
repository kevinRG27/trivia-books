import 'package:flutter_test/flutter_test.dart';
import 'package:trivia_books/models/catalog.dart';

void main() {
  test('normalizeAnswer ignores case and punctuation', () {
    expect(normalizeAnswer('  Macondo! '), 'macondo');
    expect(normalizeAnswer('Úrsula'), 'úrsula');
  });
}
