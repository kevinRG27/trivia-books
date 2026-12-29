import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:trivia_books/data/catalog_repository.dart';
import 'package:trivia_books/models/catalog.dart';

void main() {
  late Catalog catalog;

  setUpAll(() {
    final raw = File('assets/content/catalog.json').readAsStringSync();
    catalog = Catalog.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  });

  test('catalog includes Zafon and the original authors', () {
    expect(catalog.authors, hasLength(7));
    expect(
      catalog.authors.map((author) => author.name),
      containsAll([
        'Gabriel García Márquez',
        'Isabel Allende',
        'Jorge Luis Borges',
        'Julio Cortázar',
        'Mario Vargas Llosa',
        'Pablo Neruda',
        'Carlos Ruiz Zafón',
      ]),
    );
  });

  test('Zafon includes every published book', () {
    final zafon = catalog.authors.firstWhere((author) => author.id == 'zafon');
    expect(
      zafon.books.map((book) => book.title),
      containsAll([
        'El príncipe de la niebla',
        'El palacio de la medianoche',
        'Las luces de septiembre',
        'Marina',
        'La sombra del viento',
        'El juego del ángel',
        'El prisionero del cielo',
        'El laberinto de los espíritus',
        'La ciudad de vapor',
      ]),
    );
    expect(zafon.books, hasLength(9));
  });

  test('each book mixes question types and has backgrounds', () {
    for (final author in catalog.authors) {
      expect(author.background, startsWith('assets/backgrounds/'));
      for (final book in author.books) {
        expect(book.background, startsWith('assets/backgrounds/'));
        expect(book.cover, 'assets/covers/${book.id}.jpg');
        expect(book.questions.length, inInclusiveRange(8, 10));
        final types = book.questions.map((question) => question.type).toSet();
        expect(types, containsAll(QuestionType.values));
        for (final question in book.questions) {
          if (question.type == QuestionType.complete) {
            expect(question.acceptedAnswers, isNotEmpty);
          } else {
            expect(question.options.length, greaterThanOrEqualTo(2));
            expect(question.correctIndexes, isNotEmpty);
          }
        }
      }
    }
  });

  test('round builder preserves answers for every question type', () {
    final repository = CatalogRepository();
    final book = catalog.authors.firstWhere((author) => author.id == 'zafon').books.first;
    final round = repository.buildRound(book);
    expect(round, hasLength(book.questions.length));
    for (final item in round) {
      if (item.question.type == QuestionType.complete) {
        expect(item.options, isEmpty);
      } else {
        expect(item.options, hasLength(item.question.options.length));
        expect(item.correctIndexes, isNotEmpty);
      }
    }
  });
}
