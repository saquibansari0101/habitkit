import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../habits/data/habit_repository.dart';
import '../../habits/domain/habit.dart';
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
      return entry;
    });
  }
}

@riverpod
Future<List<Habit>> habits(Ref ref) {
  return ref.read(habitRepositoryProvider).getHabits();
}
