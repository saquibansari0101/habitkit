import 'package:intl/intl.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../sync/data/github_service.dart';
import '../domain/journal_entry.dart';

part 'journal_repository.g.dart';

@riverpod
JournalRepository journalRepository(Ref ref) {
  return JournalRepository(ref.read(githubServiceProvider));
}

class JournalRepository {
  final GithubService _githubService;

  JournalRepository(this._githubService);

  String _getFileName(DateTime date) {
    return '${DateFormat('yyyy-MM-dd').format(date)}.md';
  }

  Future<JournalEntry?> getEntry(DateTime date) async {
    try {
      final fileName = _getFileName(date);
      final content = await _githubService.getFileContent(fileName);

      if (content == null) return null;

      return _parseEntry(date, content);
    } catch (e) {
      return null;
    }
  }

  Future<void> saveEntry(JournalEntry entry) async {
    final fileName = _getFileName(entry.date);
    final fileContent = _serializeEntry(entry);
    await _githubService.saveFile(
      fileName,
      fileContent,
      'Update journal for ${DateFormat('yyyy-MM-dd').format(entry.date)}',
    );
  }

  JournalEntry _parseEntry(DateTime date, String fileContent) {
    // Simple front-matter parser
    final regex = RegExp(r'^---\n(.*?)\n---\n(.*)', dotAll: true);
    final match = regex.firstMatch(fileContent);

    Map<String, dynamic> habits = {};
    String content = fileContent;

    if (match != null) {
      final yamlContent = match.group(1);
      content = match.group(2)?.trim() ?? '';

      if (yamlContent != null) {
        habits = _parseYamlHabits(yamlContent);
      }
    }

    return JournalEntry(date: date, content: content, habitLogs: habits);
  }

  Map<String, dynamic> _parseYamlHabits(String yaml) {
    final habits = <String, dynamic>{};
    bool insideHabits = false;

    final lines = yaml.split('\n');
    for (var line in lines) {
      line = line.trim();
      if (line.isEmpty) continue;

      if (line == 'habits:') {
        insideHabits = true;
        continue;
      }

      if (insideHabits) {
        // Expect format: "key: value" or "- key: value" (we'll support key: value)
        final parts = line.split(':');
        if (parts.length >= 2) {
          final key = parts[0].trim();
          final value = parts[1].trim();

          // Try parse boolean
          if (value.toLowerCase() == 'true') {
            habits[key] = true;
          } else if (value.toLowerCase() == 'false') {
            habits[key] = false;
          } else {
            // Try parse number
            final numVal = num.tryParse(value);
            if (numVal != null) {
              habits[key] = numVal;
            } else {
              habits[key] = value;
            }
          }
        }
      }
    }
    return habits;
  }

  String _serializeEntry(JournalEntry entry) {
    final buffer = StringBuffer();

    // Front matter
    buffer.writeln('---');
    if (entry.habitLogs.isNotEmpty) {
      buffer.writeln('habits:');
      entry.habitLogs.forEach((key, value) {
        buffer.writeln('  $key: $value');
      });
    }
    buffer.writeln('---');
    buffer.writeln();
    buffer.write(entry.content);

    return buffer.toString();
  }
}
