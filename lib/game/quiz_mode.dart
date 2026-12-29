enum QuizMode { classic, lightning }

extension QuizModeX on QuizMode {
  String get label => switch (this) {
    QuizMode.classic => 'CLÁSICO',
    QuizMode.lightning => 'RELÁMPAGO',
  };

  String get detail => switch (this) {
    QuizMode.classic => '15 segundos por pregunta',
    QuizMode.lightning => '8 segundos · más puntos',
  };

  int get questionSeconds => switch (this) {
    QuizMode.classic => 15,
    QuizMode.lightning => 8,
  };

  double get scoreMultiplier => switch (this) {
    QuizMode.classic => 1,
    QuizMode.lightning => 1.5,
  };

  String scoreKey(String bookId) => switch (this) {
    QuizMode.classic => bookId,
    QuizMode.lightning => '$bookId:lightning',
  };
}
