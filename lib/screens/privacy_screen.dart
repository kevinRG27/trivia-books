import 'package:material_ui/material_ui.dart';
import 'package:trivia_books/theme.dart';
import 'package:trivia_books/widgets/scene_backdrop.dart';

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  static const publicUrl =
      'https://kevinrg27.github.io/trivia-books/privacy.html';

  @override
  Widget build(BuildContext context) {
    return SceneBackdrop(
      asset: 'assets/backgrounds/home.jpg',
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: const Text('PRIVACIDAD')),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: const [
            GlassPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Trivia Books no recopila datos personales.',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: TriviaColors.ice),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'La app funciona sin cuenta, sin anuncios, sin analítica y sin servidor. '
                    'El catálogo de autores, libros y preguntas viaja dentro de la aplicación.',
                    style: TextStyle(color: TriviaColors.mist),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'El único dato guardado en el teléfono es el mejor puntaje local de cada libro. '
                    'Ese valor no se envía a internet y se borra al desinstalar la app.',
                    style: TextStyle(color: TriviaColors.mist),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'No pedimos cámara, micrófono, ubicación, contactos, fotos ni identificadores publicitarios.',
                    style: TextStyle(color: TriviaColors.mist),
                  ),
                  SizedBox(height: 12),
                  Text('Política pública: $publicUrl', style: TextStyle(color: TriviaColors.mist)),
                  SizedBox(height: 12),
                  Text('Contacto: kevinRG27 en GitHub, repositorio trivia-books.', style: TextStyle(color: TriviaColors.mist)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
