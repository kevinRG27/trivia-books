import 'package:material_ui/material_ui.dart';
import 'package:trivia_books/data/catalog_repository.dart';
import 'package:trivia_books/data/score_store.dart';
import 'package:trivia_books/game/quiz_mode.dart';
import 'package:trivia_books/models/catalog.dart';
import 'package:trivia_books/screens/quiz_screen.dart';
import 'package:trivia_books/theme.dart';
import 'package:trivia_books/widgets/book_cover.dart';
import 'package:trivia_books/widgets/scene_backdrop.dart';

class BriefingScreen extends StatefulWidget {
  const BriefingScreen({
    super.key,
    required this.author,
    required this.book,
    required this.repository,
  });

  final Author author;
  final Book book;
  final CatalogRepository repository;

  @override
  State<BriefingScreen> createState() => _BriefingScreenState();
}

class _BriefingScreenState extends State<BriefingScreen> {
  QuizMode _mode = QuizMode.classic;

  @override
  Widget build(BuildContext context) {
    final book = widget.book;
    return SceneBackdrop(
      asset: book.background,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: const Text('ANTES DE EMPEZAR')),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            GlassPanel(
              child: Column(
                children: [
                  BookCover(asset: book.cover, width: 148, height: 222),
                  const SizedBox(height: 16),
                  Text(
                    book.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: TriviaColors.ice,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.author.name,
                    style: const TextStyle(color: TriviaColors.mist, fontSize: 16),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '${book.year}  ·  ${book.questions.length} preguntas',
                    style: const TextStyle(
                      color: TriviaColors.cyan,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                for (final mode in QuizMode.values) ...[
                  if (mode != QuizMode.values.first) const SizedBox(width: 10),
                  Expanded(
                    child: GlassPanel(
                      borderColor: _mode == mode
                          ? TriviaColors.cyan
                          : Colors.white24,
                      onTap: () => setState(() => _mode = mode),
                      child: Column(
                        children: [
                          Text(
                            mode.label,
                            style: const TextStyle(
                              color: TriviaColors.ice,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            mode.detail,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: TriviaColors.mist,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute<void>(
                    builder: (_) => QuizScreen(
                      author: widget.author,
                      book: book,
                      repository: widget.repository,
                      scoreStore: ScoreStore(),
                      mode: _mode,
                    ),
                  ),
                );
              },
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 14),
                child: Text('EMPEZAR'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
