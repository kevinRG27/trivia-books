import 'package:flutter_test/flutter_test.dart';
import 'package:trivia_books/game/scoring.dart';

void main() {
  test('wrong answers score zero', () {
    expect(
      scoreForAnswer(
        correct: false,
        remainingMs: 15000,
        totalMs: 15000,
        streakAfterAnswer: 0,
      ),
      0,
    );
  });

  test('fast correct answers score more than slow ones', () {
    final fast = scoreForAnswer(
      correct: true,
      remainingMs: 15000,
      totalMs: 15000,
      streakAfterAnswer: 1,
    );
    final slow = scoreForAnswer(
      correct: true,
      remainingMs: 1000,
      totalMs: 15000,
      streakAfterAnswer: 1,
    );
    expect(fast, greaterThan(slow));
    expect(fast, kBasePoints + kMaxSpeedBonus);
  });

  test('streaks add bonus points', () {
    final first = scoreForAnswer(
      correct: true,
      remainingMs: 0,
      totalMs: 15000,
      streakAfterAnswer: 1,
    );
    final third = scoreForAnswer(
      correct: true,
      remainingMs: 0,
      totalMs: 15000,
      streakAfterAnswer: 3,
    );
    expect(third, first + 2 * kStreakBonus);
  });

  test('lightning mode multiplies the score', () {
    final classic = scoreForAnswer(
      correct: true,
      remainingMs: 0,
      totalMs: 15000,
      streakAfterAnswer: 1,
    );
    final lightning = scoreForAnswer(
      correct: true,
      remainingMs: 0,
      totalMs: 8000,
      streakAfterAnswer: 1,
      multiplier: 1.5,
    );
    expect(lightning, (classic * 1.5).round());
  });
}
