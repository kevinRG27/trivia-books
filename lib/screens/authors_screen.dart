import 'package:material_ui/material_ui.dart';
import 'package:trivia_books/data/catalog_repository.dart';
import 'package:trivia_books/models/catalog.dart';
import 'package:trivia_books/screens/books_screen.dart';
import 'package:trivia_books/theme.dart';
import 'package:trivia_books/widgets/scene_backdrop.dart';

class AuthorsScreen extends StatefulWidget {
  const AuthorsScreen({
    super.key,
    required this.catalog,
    required this.repository,
  });

  final Catalog catalog;
  final CatalogRepository repository;

  @override
  State<AuthorsScreen> createState() => _AuthorsScreenState();
}

class _AuthorsScreenState extends State<AuthorsScreen> {
  String _background = 'assets/backgrounds/home.jpg';

  @override
  Widget build(BuildContext context) {
    return SceneBackdrop(
      asset: _background,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: const Text('AUTORES')),
        body: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: widget.catalog.authors.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final author = widget.catalog.authors[index];
            return GlassPanel(
              onTap: () {
                setState(() => _background = author.background);
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => BooksScreen(
                      author: author,
                      repository: widget.repository,
                    ),
                  ),
                );
              },
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          author.name,
                          style: const TextStyle(
                            color: TriviaColors.ice,
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${author.country} · ${author.books.length} libro${author.books.length == 1 ? '' : 's'}',
                          style: const TextStyle(color: TriviaColors.mist),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: TriviaColors.cyan),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
