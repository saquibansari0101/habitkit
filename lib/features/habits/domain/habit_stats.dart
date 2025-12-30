class HabitStats {
  final String habitId;
  final int currentStreak;
  final int longestStreak;
  final double completionRate; // 0.0 to 1.0
  final int totalDays;
  final int completedDays;
  final DateTime? lastCompletedDate;
  final Map<DateTime, bool> history; // For heatmap (last 365 days)

  const HabitStats({
    required this.habitId,
    required this.currentStreak,
    required this.longestStreak,
    required this.completionRate,
    required this.totalDays,
    required this.completedDays,
    this.lastCompletedDate,
    required this.history,
  });

  HabitStats.empty(String id)
    : habitId = id,
      currentStreak = 0,
      longestStreak = 0,
      completionRate = 0.0,
      totalDays = 0,
      completedDays = 0,
      lastCompletedDate = null,
      history = {};
}
