import '../../journal/domain/journal_entry.dart';
import 'habit_stats.dart';

class StatsCalculator {
  /// Calculate statistics for a specific habit from journal entries
  static HabitStats calculate(String habitId, List<JournalEntry> entries) {
    if (entries.isEmpty) {
      return HabitStats.empty(habitId);
    }

    // Sort entries by date (newest first)
    final sortedEntries = List<JournalEntry>.from(entries)
      ..sort((a, b) => b.date.compareTo(a.date));

    // Build history map and calculate stats
    final history = <DateTime, bool>{};
    int completedDays = 0;
    DateTime? lastCompletedDate;

    for (final entry in sortedEntries) {
      final dateKey = DateTime(
        entry.date.year,
        entry.date.month,
        entry.date.day,
      );
      final habitLog = entry.habitLogs[habitId];

      bool isCompleted = false;
      if (habitLog != null) {
        if (habitLog is bool) {
          isCompleted = habitLog;
        } else if (habitLog is num) {
          isCompleted = habitLog > 0;
        }
      }

      history[dateKey] = isCompleted;

      if (isCompleted) {
        completedDays++;
        lastCompletedDate ??= dateKey;
      }
    }

    // Calculate current streak
    final currentStreak = _calculateCurrentStreak(history);
    print('   [Stats] Habit $habitId current streak: $currentStreak');

    // Calculate longest streak
    final longestStreak = _calculateLongestStreak(history);

    // Calculate completion rate
    final totalDays = history.length;
    final completionRate = totalDays > 0 ? completedDays / totalDays : 0.0;

    return HabitStats(
      habitId: habitId,
      currentStreak: currentStreak,
      longestStreak: longestStreak,
      completionRate: completionRate,
      totalDays: totalDays,
      completedDays: completedDays,
      lastCompletedDate: lastCompletedDate,
      history: history,
    );
  }

  /// Calculate current streak (consecutive days from today backwards)
  static int _calculateCurrentStreak(Map<DateTime, bool> history) {
    if (history.isEmpty) return 0;

    final today = DateTime.now();
    final todayKey = DateTime(today.year, today.month, today.day);

    int streak = 0;
    DateTime checkDate = todayKey;

    print('      [Streak] Starting check from: $todayKey');
    print('      [Streak] History dates: ${history.keys.take(5).toList()}...');

    // Check if today is completed, if not check yesterday
    if (history[checkDate] != true) {
      print('      [Streak] Today not completed, checking yesterday...');
      checkDate = checkDate.subtract(const Duration(days: 1));
    }

    // Count backwards while habit was completed
    while (history[checkDate] == true) {
      streak++;
      print('      [Streak] $checkDate is completed. Streak: $streak');
      checkDate = checkDate.subtract(const Duration(days: 1));
    }

    print('      [Streak] Final streak: $streak');
    return streak;
  }

  /// Calculate longest streak ever
  static int _calculateLongestStreak(Map<DateTime, bool> history) {
    if (history.isEmpty) return 0;

    // Get sorted dates
    final dates = history.keys.toList()..sort();

    int longestStreak = 0;
    int currentStreak = 0;
    DateTime? previousDate;

    for (final date in dates) {
      if (history[date] == true) {
        if (previousDate == null || date.difference(previousDate).inDays == 1) {
          currentStreak++;
          longestStreak = currentStreak > longestStreak
              ? currentStreak
              : longestStreak;
        } else {
          currentStreak = 1;
        }
        previousDate = date;
      } else {
        currentStreak = 0;
        previousDate = null;
      }
    }

    return longestStreak;
  }

  /// Build heatmap data for last N days
  static Map<DateTime, bool> buildHeatmapData(
    String habitId,
    List<JournalEntry> entries,
    int days,
  ) {
    final heatmap = <DateTime, bool>{};
    final today = DateTime.now();

    // Initialize all days as false
    for (int i = 0; i < days; i++) {
      final date = today.subtract(Duration(days: i));
      final dateKey = DateTime(date.year, date.month, date.day);
      heatmap[dateKey] = false;
    }

    // Fill in actual data
    for (final entry in entries) {
      final dateKey = DateTime(
        entry.date.year,
        entry.date.month,
        entry.date.day,
      );
      if (heatmap.containsKey(dateKey)) {
        final habitLog = entry.habitLogs[habitId];
        if (habitLog != null) {
          if (habitLog is bool) {
            heatmap[dateKey] = habitLog;
          } else if (habitLog is num) {
            heatmap[dateKey] = habitLog > 0;
          }
        }
      }
    }

    return heatmap;
  }
}
