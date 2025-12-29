import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../habits/data/habit_repository.dart';
import '../../habits/domain/habit.dart';
import 'package:uuid/uuid.dart';

part 'habits_controller.g.dart';

@riverpod
class HabitsController extends _$HabitsController {
  @override
  FutureOr<List<Habit>> build() {
    return ref.read(habitRepositoryProvider).getHabits();
  }

  Future<void> addHabit(String title, double target, String unit) async {
    final currentList = state.value ?? [];
    final newHabit = Habit(
      id: const Uuid().v4(),
      title: title,
      target: target,
      unit: unit,
    );
    final newList = [...currentList, newHabit];
    
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(habitRepositoryProvider).saveHabits(newList);
      return newList;
    });
  }

  Future<void> deleteHabit(String id) async {
    final currentList = state.value ?? [];
    final newList = currentList.where((h) => h.id != id).toList();

    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await ref.read(habitRepositoryProvider).saveHabits(newList);
      return newList;
    });
  }
}
