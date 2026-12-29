import 'package:material_ui/material_ui.dart';
import 'package:trivia_books/game/quiz_mode.dart';
import 'package:trivia_books/models/catalog.dart';
import 'package:trivia_books/theme.dart';
import 'package:trivia_books/widgets/book_cover.dart';
import 'package:trivia_books/widgets/confetti_overlay.dart';
import 'package:trivia_books/widgets/scene_backdrop.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.author,
    required this.book,
    required this.score,
    required this.correctCount,
    required this.totalQuestions,
    required this.bestScore,
    required this.elapsed,
    required this.mode,
    required this.perfect,
  });

  final Author author;
  final Book book;
  final int score;
  final int correctCount;
  final int totalQuestions;
  final int bestScore;
  final Duration elapsed;
  final QuizMode mode;
  final bool perfect;

  @override
  Widget build(BuildContext context) {
    return SceneBackdrop(
      asset: book.background,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: const Text('RESULTADO')),
        body: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  GlassPanel(
                    child: Column(
                      children: [
                        BookCover(asset: book.cover, width: 92, height: 138),
                        const SizedBox(height: 14),
                        Text(
                          book.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: TriviaColors.ice,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(author.name, style: const TextStyle(color: TriviaColors.mist)),
                        const SizedBox(height: 6),
                        Text(
                          mode.label,
                          style: const TextStyle(
                            color: TriviaColors.cyan,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        if (perfect) ...[
                          const SizedBox(height: 10),
                          const Text(
                            '¡Ronda perfecta!',
                            style: TextStyle(
                              color: TriviaColors.success,
                              fontWeight: FontWeight.w900,
                              fontSize: 18,
                            ),
                          ),
                        ],
                        const SizedBox(height: 20),
                        _Stat(label: 'Puntaje', value: '$score'),
                        _Stat(label: 'Aciertos', value: '$correctCount / $totalQuestions'),
                        _Stat(label: 'Tiempo', value: '${elapsed.inSeconds}s'),
                        _Stat(label: 'Mejor puntaje', value: '$bestScore'),
                      ],
                    ),
                  ),
                  const Spacer(),
                  FilledButton(
                    onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
                    child: const Text('VOLVER AL INICIO'),
                  ),
                ],
              ),
            ),
            if (perfect) const ConfettiOverlay(),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: TriviaColors.mist)),
          Text(
            value,
            style: const TextStyle(
              color: TriviaColors.cyan,
              fontWeight: FontWeight.w800,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}
