import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'journal_controller.dart';

class EditorScreen extends ConsumerStatefulWidget {
  final DateTime date;

  const EditorScreen({super.key, required this.date});

  @override
  ConsumerState<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends ConsumerState<EditorScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _contentController = TextEditingController();
  final Map<String, dynamic> _habitValues = {};
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  void _initializeData(data) {
    if (_isInitialized) return;
    if (data != null) {
      _contentController.text = data.content;
      _habitValues.addAll(data.habitLogs);
    }
    _isInitialized = true;
  }

  Future<void> _save() async {
    await ref
        .read(journalControllerProvider(widget.date).notifier)
        .save(_contentController.text, _habitValues);
    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Saved!')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final journalAsync = ref.watch(journalControllerProvider(widget.date));

    return Scaffold(
      appBar: AppBar(
        title: Text('Entry for ${widget.date.toString().split(' ')[0]}'),
        actions: [
          IconButton(icon: const Icon(LucideIcons.save), onPressed: _save),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Write'),
            Tab(text: 'Habits'),
          ],
        ),
      ),
      body: journalAsync.when(
        data: (journal) {
          _initializeData(journal);
          return TabBarView(
            controller: _tabController,
            children: [_buildEditor(), _buildHabits()],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
    );
  }

  Widget _buildEditor() {
    return Column(
      children: [
        Expanded(
          child: TextField(
            controller: _contentController,
            maxLines: null,
            expands: true,
            decoration: const InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.all(16),
              hintText: 'Start writing your day...',
            ),
            style: const TextStyle(fontSize: 16),
          ),
        ),
      ],
    );
  }

  Widget _buildHabits() {
    final habitsAsync = ref.watch(habitsProvider);

    return habitsAsync.when(
      data: (habits) {
        if (habits.isEmpty) {
          return const Center(
            child: Text(
              'No habits defined. Create "habits.json" in your repo.',
            ),
          );
        }
        return ListView.builder(
          itemCount: habits.length,
          itemBuilder: (context, index) {
            final habit = habits[index];
            final currentVal = _habitValues[habit.id];

            // For now, assume simple boolean toggle for everything unless target is > 1
            // Refine this logic based on 'target' later.
            if (habit.target == 1) {
              final bool isDone = currentVal == true;
              return SwitchListTile(
                title: Text(habit.title),
                subtitle: Text('Target: ${habit.target} ${habit.unit}'),
                value: isDone,
                onChanged: (val) {
                  setState(() {
                    _habitValues[habit.id] = val;
                  });
                },
              );
            } else {
              // Counter
              final num count = (currentVal is num) ? currentVal : 0;
              return ListTile(
                title: Text(habit.title),
                subtitle: Text('Target: ${habit.target} ${habit.unit}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(LucideIcons.minus),
                      onPressed: () {
                        setState(() {
                          final newVal = (count - 1).clamp(0, 999);
                          _habitValues[habit.id] = newVal;
                        });
                      },
                    ),
                    Text(count.toString()),
                    IconButton(
                      icon: const Icon(LucideIcons.plus),
                      onPressed: () {
                        setState(() {
                          final newVal = (count + 1).clamp(0, 999);
                          _habitValues[habit.id] = newVal;
                        });
                      },
                    ),
                  ],
                ),
              );
            }
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, s) => Center(child: Text('Error loading habits: $e')),
    );
  }
}
