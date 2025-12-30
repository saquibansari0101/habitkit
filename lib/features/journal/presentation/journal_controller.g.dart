// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'journal_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(JournalController)
final journalControllerProvider = JournalControllerFamily._();

final class JournalControllerProvider
    extends $AsyncNotifierProvider<JournalController, JournalEntry?> {
  JournalControllerProvider._({
    required JournalControllerFamily super.from,
    required DateTime super.argument,
  }) : super(
         retry: null,
         name: r'journalControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$journalControllerHash();

  @override
  String toString() {
    return r'journalControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  JournalController create() => JournalController();

  @override
  bool operator ==(Object other) {
    return other is JournalControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$journalControllerHash() => r'46ce7bccc48135851ca33cdb0428671a9757a9f6';

final class JournalControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          JournalController,
          AsyncValue<JournalEntry?>,
          JournalEntry?,
          FutureOr<JournalEntry?>,
          DateTime
        > {
  JournalControllerFamily._()
    : super(
        retry: null,
        name: r'journalControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  JournalControllerProvider call(DateTime date) =>
      JournalControllerProvider._(argument: date, from: this);

  @override
  String toString() => r'journalControllerProvider';
}

abstract class _$JournalController extends $AsyncNotifier<JournalEntry?> {
  late final _$args = ref.$arg as DateTime;
  DateTime get date => _$args;

  FutureOr<JournalEntry?> build(DateTime date);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<JournalEntry?>, JournalEntry?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<JournalEntry?>, JournalEntry?>,
              AsyncValue<JournalEntry?>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(habits)
final habitsProvider = HabitsProvider._();

final class HabitsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Habit>>,
          List<Habit>,
          FutureOr<List<Habit>>
        >
    with $FutureModifier<List<Habit>>, $FutureProvider<List<Habit>> {
  HabitsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'habitsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$habitsHash();

  @$internal
  @override
  $FutureProviderElement<List<Habit>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Habit>> create(Ref ref) {
    return habits(ref);
  }
}

String _$habitsHash() => r'8dd08792d7e488b21aeea8a0b60c6b7d50647f88';

@ProviderFor(recentEntries)
final recentEntriesProvider = RecentEntriesProvider._();

final class RecentEntriesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<JournalEntry>>,
          List<JournalEntry>,
          FutureOr<List<JournalEntry>>
        >
    with
        $FutureModifier<List<JournalEntry>>,
        $FutureProvider<List<JournalEntry>> {
  RecentEntriesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recentEntriesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recentEntriesHash();

  @$internal
  @override
  $FutureProviderElement<List<JournalEntry>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<JournalEntry>> create(Ref ref) {
    return recentEntries(ref);
  }
}

String _$recentEntriesHash() => r'ea6fef5beba1fe2aec0852e3c5a39fa62088e69d';

@ProviderFor(habitStats)
final habitStatsProvider = HabitStatsProvider._();

final class HabitStatsProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, HabitStats>>,
          Map<String, HabitStats>,
          FutureOr<Map<String, HabitStats>>
        >
    with
        $FutureModifier<Map<String, HabitStats>>,
        $FutureProvider<Map<String, HabitStats>> {
  HabitStatsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'habitStatsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$habitStatsHash();

  @$internal
  @override
  $FutureProviderElement<Map<String, HabitStats>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Map<String, HabitStats>> create(Ref ref) {
    return habitStats(ref);
  }
}

String _$habitStatsHash() => r'a0d725a41c808bd0eccc93669f82bae83ce72a5f';
