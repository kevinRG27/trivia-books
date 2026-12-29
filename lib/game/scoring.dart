const int kQuestionSeconds = 15;
const int kBasePoints = 1000;
const int kMaxSpeedBonus = 500;
const int kStreakBonus = 100;

int scoreForAnswer({
  required bool correct,
  required int remainingMs,
  required int totalMs,
  required int streakAfterAnswer,
  double multiplier = 1,
}) {
  if (!correct || totalMs <= 0) {
    return 0;
  }
  final clampedRemaining = remainingMs.clamp(0, totalMs);
  final speedBonus = ((clampedRemaining / totalMs) * kMaxSpeedBonus).round();
  final streakBonus = streakAfterAnswer > 1
      ? (streakAfterAnswer - 1) * kStreakBonus
      : 0;
  return ((kBasePoints + speedBonus + streakBonus) * multiplier).round();
}
