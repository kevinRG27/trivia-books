enum QuestionType { multiple, boolean, complete, multi }

QuestionType questionTypeFrom(String? raw) {
  return switch (raw) {
    'boolean' => QuestionType.boolean,
    'complete' => QuestionType.complete,
    'multi' => QuestionType.multi,
    _ => QuestionType.multiple,
  };
}

class Catalog {
  const Catalog({required this.authors});

  final List<Author> authors;

  factory Catalog.fromJson(Map<String, dynamic> json) {
    final rawAuthors = json['authors'];
    if (rawAuthors is! List) {
      throw const FormatException('El catálogo no contiene autores.');
    }
    return Catalog(
      authors: rawAuthors
          .map((item) => Author.fromJson(item as Map<String, dynamic>))
          .toList(growable: false),
    );
  }
}

class Author {
  const Author({
    required this.id,
    required this.name,
    required this.country,
    required this.background,
    required this.books,
  });

  final String id;
  final String name;
  final String country;
  final String background;
  final List<Book> books;

  factory Author.fromJson(Map<String, dynamic> json) {
    final rawBooks = json['books'];
    if (rawBooks is! List) {
      throw FormatException('El autor ${json['id']} no contiene libros.');
    }
    return Author(
      id: json['id'] as String,
      name: json['name'] as String,
      country: json['country'] as String,
      background: json['background'] as String? ?? 'assets/backgrounds/home.jpg',
      books: rawBooks
          .map((item) => Book.fromJson(item as Map<String, dynamic>))
          .toList(growable: false),
    );
  }
}

class Book {
  const Book({
    required this.id,
    required this.title,
    required this.year,
    required this.background,
    required this.questions,
  });

  final String id;
  final String title;
  final int year;
  final String background;
  final List<Question> questions;

  String get cover => 'assets/covers/$id.jpg';

  factory Book.fromJson(Map<String, dynamic> json) {
    final rawQuestions = json['questions'];
    if (rawQuestions is! List) {
      throw FormatException('El libro ${json['id']} no contiene preguntas.');
    }
    return Book(
      id: json['id'] as String,
      title: json['title'] as String,
      year: json['year'] as int,
      background: json['background'] as String? ?? 'assets/backgrounds/home.jpg',
      questions: rawQuestions
          .map((item) => Question.fromJson(item as Map<String, dynamic>))
          .toList(growable: false),
    );
  }
}

class Question {
  const Question({
    required this.id,
    required this.type,
    required this.prompt,
    required this.options,
    required this.correctIndexes,
    required this.acceptedAnswers,
  });

  final String id;
  final QuestionType type;
  final String prompt;
  final List<String> options;
  final List<int> correctIndexes;
  final List<String> acceptedAnswers;

  factory Question.fromJson(Map<String, dynamic> json) {
    final type = questionTypeFrom(json['type'] as String?);
    final prompt = json['prompt'] as String;
    final id = json['id'] as String;

    if (type == QuestionType.complete) {
      final answers = <String>[
        if (json['answer'] is String) json['answer'] as String,
        ...((json['acceptedAnswers'] as List?)?.cast<String>() ?? const []),
      ];
      if (answers.isEmpty) {
        throw FormatException('La pregunta $id no tiene respuesta para completar.');
      }
      return Question(
        id: id,
        type: type,
        prompt: prompt,
        options: const [],
        correctIndexes: const [],
        acceptedAnswers: answers,
      );
    }

    final rawOptions = json['options'];
    if (rawOptions is! List || rawOptions.length < 2) {
      throw FormatException('La pregunta $id necesita opciones.');
    }
    final options = rawOptions.cast<String>();
    final indexes = <int>[
      if (json['correctIndex'] is int) json['correctIndex'] as int,
      ...((json['correctIndexes'] as List?)?.cast<int>() ?? const []),
    ];
    if (indexes.isEmpty) {
      throw FormatException('La pregunta $id no tiene respuestas correctas.');
    }
    for (final index in indexes) {
      if (index < 0 || index >= options.length) {
        throw FormatException('La pregunta $id tiene un índice correcto inválido.');
      }
    }
    if (type == QuestionType.boolean && options.length != 2) {
      throw FormatException('La pregunta $id de verdadero/falso debe tener 2 opciones.');
    }
    if (type == QuestionType.multiple && indexes.length != 1) {
      throw FormatException('La pregunta $id de opción múltiple debe tener 1 correcta.');
    }
    return Question(
      id: id,
      type: type,
      prompt: prompt,
      options: options,
      correctIndexes: indexes.toSet().toList()..sort(),
      acceptedAnswers: const [],
    );
  }
}

class ShuffledQuestion {
  const ShuffledQuestion({
    required this.question,
    required this.options,
    required this.correctIndexes,
  });

  final Question question;
  final List<String> options;
  final List<int> correctIndexes;
}

String normalizeAnswer(String value) {
  return value
      .toLowerCase()
      .trim()
      .replaceAll(RegExp(r'[¿?¡!.,;:]'), '')
      .replaceAll(RegExp(r'\s+'), ' ');
}
