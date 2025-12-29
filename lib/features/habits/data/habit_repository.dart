import 'dart:convert';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../sync/data/github_service.dart';
import '../domain/habit.dart';

part 'habit_repository.g.dart';

@riverpod
HabitRepository habitRepository(Ref ref) {
  return HabitRepository(ref.read(githubServiceProvider));
}

class HabitRepository {
  final GithubService _githubService;
  static const String _fileName = 'habits.json';

  HabitRepository(this._githubService);

  Future<List<Habit>> getHabits() async {
    try {
      final content = await _githubService.getFileContent(_fileName);
      if (content == null) return [];

      final List<dynamic> jsonList = jsonDecode(content);
      return jsonList.map((e) => Habit.fromJson(e)).toList();
    } catch (e) {
      // Return empty list on error or if file doesn't exist
      return [];
    }
  }

  Future<void> saveHabits(List<Habit> habits) async {
    final jsonString = jsonEncode(habits.map((e) => e.toJson()).toList());
    await _githubService.saveFile(
      _fileName,
      jsonString,
      'Update habits config',
    );
  }
}
