import 'package:shared_preferences/shared_preferences.dart';

class ScoreStore {
  static String _key(String bookId) => 'best_score_$bookId';

  Future<int> bestFor(String bookId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_key(bookId)) ?? 0;
  }

  Future<int> saveIfBest(String bookId, int score) async {
    final prefs = await SharedPreferences.getInstance();
    final current = prefs.getInt(_key(bookId)) ?? 0;
    if (score > current) {
      await prefs.setInt(_key(bookId), score);
      return score;
    }
    return current;
  }
}
