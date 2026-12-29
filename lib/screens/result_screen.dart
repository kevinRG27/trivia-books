import 'package:material_ui/material_ui.dart';
import 'package:trivia_books/models/catalog.dart';
import 'package:trivia_books/theme.dart';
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
  });

  final Author author;
  final Book book;
  final int score;
  final int correctCount;
  final int totalQuestions;
  final int bestScore;
  final Duration elapsed;

  @override
  Widget build(BuildContext context) {
    return SceneBackdrop(
      asset: book.background,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: const Text('RESULTADO')),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              GlassPanel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(book.title, style: const TextStyle(color: TriviaColors.ice, fontSize: 22, fontWeight: FontWeight.w800)),
                    Text(author.name, style: const TextStyle(color: TriviaColors.mist)),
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
          Text(value, style: const TextStyle(color: TriviaColors.cyan, fontWeight: FontWeight.w800, fontSize: 18)),
        ],
      ),
    );
  }
}
