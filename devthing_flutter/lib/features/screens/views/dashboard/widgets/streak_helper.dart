class StreakHelper {
  static int calculateStreak({
    required List<DateTime> questionDates,
    required List<DateTime> answerDates,
  }) {
    final allDates = [
      ...questionDates,
      ...answerDates,
    ]
        .map((d) => DateTime(d.year, d.month, d.day))
        .toSet()
        .toList()
      ..sort((a, b) => b.compareTo(a));

    if (allDates.isEmpty) return 0;

    final today = DateTime.now();
    final todayNorm = DateTime(today.year, today.month, today.day);
    final yesterday = todayNorm.subtract(const Duration(days: 1));

    if (allDates.first != todayNorm && allDates.first != yesterday) return 0;

    int streak = 1;
    for (int i = 1; i < allDates.length; i++) {
      final diff = allDates[i - 1].difference(allDates[i]).inDays;
      if (diff == 1) {
        streak++;
      } else {
        break;
      }
    }

    return streak;
  }

  static String getStreakMessage(int streak) {
    if (streak == 0) return 'Start your streak today!';
    if (streak == 1) return 'Day 1 — just getting started!';
    if (streak == 2) return 'Two days in, don\'t stop!';
    if (streak == 3) return 'Hat trick! 3 days strong 🎯';
    if (streak < 7) return '$streak days — building momentum!';
    if (streak == 7) return 'One full week! 🏆';
    if (streak < 14) return '$streak days — you\'re consistent!';
    if (streak == 14) return 'Two weeks of grind! 💪';
    if (streak < 21) return '$streak days — unstoppable!';
    if (streak == 21) return '3 weeks straight! 🔥🔥';
    if (streak < 30) return '$streak days — legend in progress!';
    if (streak == 30) return 'One month! You\'re a machine! 🤖';
    if (streak < 60) return '$streak days — elite level!';
    if (streak < 100) return '$streak days — absolutely insane! 🚀';
    return '${streak}d streak — you\'re a goat 🐐';
  }
}