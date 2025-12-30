import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../sync/presentation/settings_screen.dart';
import '../../habits/presentation/habits_screen.dart';
import 'editor_screen.dart';
import 'journal_controller.dart';
import 'widgets/entry_card.dart';

class JournalScreen extends ConsumerWidget {
  const JournalScreen({super.key});

  Future<void> _showDatePicker(BuildContext context) async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );

    if (selectedDate != null && context.mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => EditorScreen(date: selectedDate)),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recentEntriesAsync = ref.watch(recentEntriesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Journal'),
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.calendar),
            onPressed: () => _showDatePicker(context),
          ),
          IconButton(
            icon: const Icon(LucideIcons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(LucideIcons.listTodo),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HabitsScreen()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTodayCard(context, ref),
            const SizedBox(height: 24),
            Text(
              'Recent Entries',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            recentEntriesAsync.when(
              data: (entries) {
                if (entries.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Text(
                        'No entries yet. Start journaling!',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ),
                  );
                }

                // Fetch habits for name lookup
                final habitsAsync = ref.watch(habitsProvider);

                return habitsAsync.when(
                  data: (habits) {
                    return Column(
                      children: entries.map((entry) {
                        return EntryCard(
                          entry: entry,
                          habits: habits,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => EditorScreen(date: entry.date),
                              ),
                            );
                          },
                        );
                      }).toList(),
                    );
                  },
                  loading: () => Column(
                    children: entries.map((entry) {
                      return EntryCard(
                        entry: entry,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => EditorScreen(date: entry.date),
                            ),
                          );
                        },
                      );
                    }).toList(),
                  ),
                  error: (e, s) => Column(
                    children: entries.map((entry) {
                      return EntryCard(
                        entry: entry,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => EditorScreen(date: entry.date),
                            ),
                          );
                        },
                      );
                    }).toList(),
                  ),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, s) => Center(child: Text('Error: $e')),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => EditorScreen(date: DateTime.now()),
            ),
          );
        },
        child: Icon(LucideIcons.pencil),
      ),
    );
  }

  Widget _buildTodayCard(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(habitStatsProvider);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => EditorScreen(date: DateTime.now()),
            ),
          );
        },
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primary,
                Theme.of(context).colorScheme.secondary,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Today',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  // Show active streaks
                  statsAsync.when(
                    data: (stats) {
                      final activeStreaks = stats.values
                          .where((s) => s.currentStreak > 0)
                          .toList();

                      print(
                        '🏠 Home Screen active streaks: ${activeStreaks.length}',
                      );

                      if (activeStreaks.isEmpty) return const SizedBox.shrink();

                      return Wrap(
                        spacing: 8,
                        children: activeStreaks.take(3).map((stat) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Text(
                                  '🔥',
                                  style: TextStyle(fontSize: 14),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '${stat.currentStreak}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      );
                    },
                    loading: () {
                      print('⌛ Loading habit stats for Home Screen...');
                      return const SizedBox.shrink();
                    },
                    error: (e, s) {
                      print('❌ Error loading habit stats for Home Screen: $e');
                      return const SizedBox.shrink();
                    },
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                'Write your story',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Icon(
                    LucideIcons.checkCircle,
                    color: Colors.white70,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Tap to journal',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
