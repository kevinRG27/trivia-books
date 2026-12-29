import 'package:material_ui/material_ui.dart';
import 'package:trivia_books/data/catalog_repository.dart';
import 'package:trivia_books/models/catalog.dart';
import 'package:trivia_books/screens/briefing_screen.dart';
import 'package:trivia_books/theme.dart';
import 'package:trivia_books/widgets/book_cover.dart';
import 'package:trivia_books/widgets/scene_backdrop.dart';

class BooksScreen extends StatefulWidget {
  const BooksScreen({
    super.key,
    required this.author,
    required this.repository,
  });

  final Author author;
  final CatalogRepository repository;

  @override
  State<BooksScreen> createState() => _BooksScreenState();
}

class _BooksScreenState extends State<BooksScreen> {
  late String _background = widget.author.background;

  @override
  Widget build(BuildContext context) {
    return SceneBackdrop(
      asset: _background,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: Text(widget.author.name.toUpperCase())),
        body: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: widget.author.books.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final book = widget.author.books[index];
            return GlassPanel(
              borderColor: TriviaColors.violet,
              onTap: () {
                setState(() => _background = book.background);
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => BriefingScreen(
                      author: widget.author,
                      book: book,
                      repository: widget.repository,
                    ),
                  ),
                );
              },
              child: Row(
                children: [
                  BookCover(asset: book.cover, width: 48, height: 72),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          book.title,
                          style: const TextStyle(
                            color: TriviaColors.ice,
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${book.year} · ${book.questions.length} preguntas',
                          style: const TextStyle(color: TriviaColors.mist),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.play_arrow_rounded, color: TriviaColors.cyan),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
