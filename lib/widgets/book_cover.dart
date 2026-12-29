import 'package:material_ui/material_ui.dart';
import 'package:trivia_books/theme.dart';

class BookCover extends StatelessWidget {
  const BookCover({
    super.key,
    required this.asset,
    this.width = 56,
    this.height = 84,
  });

  final String asset;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: TriviaColors.cyan.withValues(alpha: 0.55)),
        boxShadow: [
          BoxShadow(
            color: TriviaColors.cyan.withValues(alpha: 0.18),
            blurRadius: 12,
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(
        asset,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => const ColoredBox(
          color: TriviaColors.voidBlack,
          child: Icon(Icons.menu_book_rounded, color: TriviaColors.cyan),
        ),
      ),
    );
  }
}
