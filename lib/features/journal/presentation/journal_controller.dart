import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../habits/data/habit_repository.dart';
import '../../habits/domain/habit.dart';
import '../../habits/domain/habit_stats.dart';
import '../../habits/domain/stats_calculator.dart';
import '../data/journal_repository.dart';
import '../domain/journal_entry.dart';

part 'journal_controller.g.dart';

@riverpod
class JournalController extends _$JournalController {
  @override
  FutureOr<JournalEntry?> build(DateTime date) async {
    final repository = ref.read(journalRepositoryProvider);
    return repository.getEntry(date);
  }

  Future<void> save(String content, Map<String, dynamic> habitLogs) async {
    final repository = ref.read(journalRepositoryProvider);
    final entry = JournalEntry(
      date: date,
      content: content,
      habitLogs: habitLogs,
    );
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await repository.saveEntry(entry);

      // Invalidate providers to refresh home screen
      ref.invalidate(recentEntriesProvider);
      ref.invalidate(habitStatsProvider);

      return entry;
    });
  }
}

@riverpod
Future<List<Habit>> habits(Ref ref) {
  return ref.read(habitRepositoryProvider).getHabits();
}

@riverpod
Future<List<JournalEntry>> recentEntries(Ref ref) async {
  final repository = ref.read(journalRepositoryProvider);
  final entries = <JournalEntry>[];

  // Fetch last 7 days
  for (int i = 0; i < 7; i++) {
    final date = DateTime.now().subtract(Duration(days: i));
    final entry = await repository.getEntry(date);
    if (entry != null) {
      entries.add(entry);
    }
  }

  return entries;
}

@riverpod
Future<Map<String, HabitStats>> habitStats(Ref ref) async {
  print('🔄 Calculating habit stats...');
  final repository = ref.read(journalRepositoryProvider);

  List<Habit> habits;
  try {
    habits = await ref.watch(habitsProvider.future);
    print(
      '   Found ${habits.length} habits: ${habits.map((h) => h.title).toList()}',
    );
  } catch (e) {
    print('   ❌ Error fetching habits: $e');
    return {};
  }

  if (habits.isEmpty) {
    print('   ⚠️ No habits defined, returning empty stats');
    return {};
  }

  // Fetch last 365 days of entries in parallel (chunks of 30 to avoid overwhelming)
  final entries = <JournalEntry>[];
  final now = DateTime.now();
  final dateRange = List.generate(365, (i) => now.subtract(Duration(days: i)));

  print('   Fetching entries for last 365 days in parallel...');
  final entryFutures = dateRange
      .map((date) => repository.getEntry(date))
      .toList();
  final results = await Future.wait(entryFutures);

  for (final entry in results) {
    if (entry != null) {
      entries.add(entry);
    }
  }

  print('   ✅ Found ${entries.length} journal entries in last 365 days');

  // Calculate stats for each habit
  final stats = <String, HabitStats>{};
  for (final habit in habits) {
    stats[habit.id] = StatsCalculator.calculate(habit.id, entries);
    print(
      '   Stat for ${habit.title} (${habit.id}): streak=${stats[habit.id]?.currentStreak}',
    );
  }

  return stats;
}
