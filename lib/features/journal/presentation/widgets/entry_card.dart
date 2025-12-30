import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../domain/journal_entry.dart';

class EntryCard extends StatelessWidget {
  final JournalEntry entry;
  final VoidCallback onTap;
  final List<dynamic> habits; // List of Habit objects

  const EntryCard({
    super.key,
    required this.entry,
    required this.onTap,
    this.habits = const [],
  });

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final entryDate = DateTime(date.year, date.month, date.day);

    final difference = today.difference(entryDate).inDays;

    if (difference == 0) return 'Today';
    if (difference == 1) return 'Yesterday';
    if (difference == -1) return 'Tomorrow';

    return DateFormat('MMM dd, yyyy').format(date);
  }

  @override
  Widget build(BuildContext context) {
    final preview = entry.content.isEmpty
        ? 'No content yet...'
        : entry.content.length > 100
        ? '${entry.content.substring(0, 100)}...'
        : entry.content;

    // Count completed habits
    final totalHabits = entry.habitLogs.length;
    final completedHabits = entry.habitLogs.values.where((v) {
      if (v is bool) return v;
      if (v is num) return v > 0;
      return false;
    }).length;

    return Card(
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    LucideIcons.calendar,
                    size: 16,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _formatDate(entry.date),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const Spacer(),
                  if (totalHabits > 0)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: completedHabits == totalHabits
                            ? Colors.green.withOpacity(0.2)
                            : Colors.orange.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '$completedHabits/$totalHabits',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: completedHabits == totalHabits
                              ? Colors.green
                              : Colors.orange,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                preview,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: Colors.grey[400]),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              if (entry.habitLogs.isNotEmpty) ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: entry.habitLogs.entries.map((e) {
                    final isDone = e.value is bool
                        ? e.value
                        : (e.value as num) > 0;

                    // Find habit name from ID
                    String habitName = e.key;

                    // Look up habit by ID
                    for (final habit in habits) {
                      if (habit.id == e.key) {
                        habitName = habit.title;
                        break;
                      }
                    }

                    return Chip(
                      label: Text(
                        habitName,
                        style: const TextStyle(fontSize: 11),
                      ),
                      avatar: Icon(
                        isDone ? LucideIcons.checkCircle2 : LucideIcons.circle,
                        size: 14,
                        color: isDone ? Colors.green : Colors.grey,
                      ),
                      visualDensity: VisualDensity.compact,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    );
                  }).toList(),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
