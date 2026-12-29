import 'dart:convert';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:trivia_books/models/catalog.dart';

class CatalogRepository {
  CatalogRepository({AssetBundle? bundle, Random? random})
    : _bundle = bundle ?? rootBundle,
      _random = random ?? Random();

  static const assetPath = 'assets/content/catalog.json';

  final AssetBundle _bundle;
  final Random _random;

  Future<Catalog> load() async {
    final raw = await _bundle.loadString(assetPath);
    final decoded = jsonDecode(raw);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('El catálogo JSON es inválido.');
    }
    return Catalog.fromJson(decoded);
  }

  List<ShuffledQuestion> buildRound(Book book) {
    final questions = [...book.questions]..shuffle(_random);
    return questions.map(_prepareQuestion).toList(growable: false);
  }

  ShuffledQuestion _prepareQuestion(Question question) {
    if (question.type == QuestionType.complete ||
        question.type == QuestionType.boolean) {
      return ShuffledQuestion(
        question: question,
        options: question.options,
        correctIndexes: question.correctIndexes,
      );
    }
    final indexed = [
      for (var i = 0; i < question.options.length; i++)
        (index: i, text: question.options[i]),
    ]..shuffle(_random);
    final correctIndexes = [
      for (var i = 0; i < indexed.length; i++)
        if (question.correctIndexes.contains(indexed[i].index)) i,
    ];
    return ShuffledQuestion(
      question: question,
      options: indexed.map((option) => option.text).toList(growable: false),
      correctIndexes: correctIndexes,
    );
  }
}
