class Habit {
  final String id;
  final String title;
  final double target;
  final String unit;

  const Habit({
    required this.id,
    required this.title,
    this.target = 1,
    this.unit = 'times',
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'target': target,
      'unit': unit,
    };
  }

  factory Habit.fromJson(Map<String, dynamic> json) {
    return Habit(
      id: json['id'] as String,
      title: json['title'] as String,
      target: (json['target'] as num).toDouble(),
      unit: json['unit'] as String? ?? 'times',
    );
  }
}
