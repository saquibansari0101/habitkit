import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'features/journal/presentation/journal_screen.dart';

void main() {
  runApp(const ProviderScope(child: HabitKitApp()));
}

class HabitKitApp extends StatelessWidget {
  const HabitKitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HabitKit',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const JournalScreen(),
    );
  }
}
