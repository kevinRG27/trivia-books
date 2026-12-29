import 'package:material_ui/material_ui.dart';

class TriviaColors {
  static const voidBlack = Color(0xFF05060D);
  static const panel = Color(0xCC0B1224);
  static const cyan = Color(0xFF4DE2FF);
  static const violet = Color(0xFF9B7BFF);
  static const magenta = Color(0xFFFF4FD8);
  static const ice = Color(0xFFE8F7FF);
  static const mist = Color(0xFF9BB0C9);
  static const success = Color(0xFF3DFFB0);
  static const danger = Color(0xFFFF5D7A);
}

ThemeData buildTriviaTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: TriviaColors.cyan,
    brightness: Brightness.dark,
    primary: TriviaColors.cyan,
    secondary: TriviaColors.violet,
    surface: TriviaColors.voidBlack,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: Colors.transparent,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: TriviaColors.ice,
      centerTitle: true,
      elevation: 0,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: TriviaColors.cyan,
        foregroundColor: TriviaColors.voidBlack,
        textStyle: const TextStyle(fontWeight: FontWeight.w800, letterSpacing: 0.6),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
    ),
  );
}
