import 'package:material_ui/material_ui.dart';
import 'package:trivia_books/data/catalog_repository.dart';
import 'package:trivia_books/models/catalog.dart';
import 'package:trivia_books/screens/authors_screen.dart';
import 'package:trivia_books/screens/privacy_screen.dart';
import 'package:trivia_books/theme.dart';
import 'package:trivia_books/widgets/scene_backdrop.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.repository});

  final CatalogRepository repository;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final Future<Catalog> _catalog = widget.repository.load();

  @override
  Widget build(BuildContext context) {
    return SceneBackdrop(
      asset: 'assets/backgrounds/home.jpg',
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: FutureBuilder<Catalog>(
            future: _catalog,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return const Center(child: Text('No se pudo cargar el catálogo local.'));
              }
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }
              final catalog = snapshot.data!;
              return Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Spacer(),
                    GlassPanel(
                      child: Column(
                        children: [
                          const Icon(Icons.auto_stories_rounded, size: 72, color: TriviaColors.cyan),
                          const SizedBox(height: 16),
                          Text(
                            'TRIVIA BOOKS',
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              color: TriviaColors.ice,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 3,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Archivo literario. Elige un autor, entra al libro y responde contra el reloj.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: TriviaColors.mist),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    FilledButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => AuthorsScreen(
                              catalog: catalog,
                              repository: widget.repository,
                            ),
                          ),
                        );
                      },
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        child: Text('INICIAR'),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const PrivacyScreen(),
                          ),
                        );
                      },
                      child: const Text('Privacidad'),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
