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

String _$journalControllerHash() => r'44ebd61c104ec3c1086bf11e8bc05bf7a3ea4f07';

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

String _$habitsHash() => r'f0f26babd6e86f8c35ba02a5fcdee94d737a9c6f';
