import 'package:material_ui/material_ui.dart';
import 'package:trivia_books/data/catalog_repository.dart';
import 'package:trivia_books/screens/home_screen.dart';
import 'package:trivia_books/theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(TriviaBooksApp(repository: CatalogRepository()));
}

class TriviaBooksApp extends StatelessWidget {
  const TriviaBooksApp({super.key, required this.repository});

  final CatalogRepository repository;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trivia Books',
      debugShowCheckedModeBanner: false,
      theme: buildTriviaTheme(),
      home: HomeScreen(repository: repository),
    );
  }
}
