class JournalEntry {
  final DateTime date;
  final String content;
  final Map<String, dynamic> habitLogs;

  const JournalEntry({
    required this.date,
    required this.content,
    this.habitLogs = const {},
  });

  JournalEntry copyWith({
    DateTime? date,
    String? content,
    Map<String, dynamic>? habitLogs,
  }) {
    return JournalEntry(
      date: date ?? this.date,
      content: content ?? this.content,
      habitLogs: habitLogs ?? this.habitLogs,
    );
  }
}
