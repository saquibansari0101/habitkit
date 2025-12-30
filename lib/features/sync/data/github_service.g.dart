// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'github_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(githubService)
final githubServiceProvider = GithubServiceProvider._();

final class GithubServiceProvider
    extends $FunctionalProvider<GithubService, GithubService, GithubService>
    with $Provider<GithubService> {
  GithubServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'githubServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$githubServiceHash();

  @$internal
  @override
  $ProviderElement<GithubService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GithubService create(Ref ref) {
    return githubService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GithubService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GithubService>(value),
    );
  }
}

String _$githubServiceHash() => r'b2c8ea5386e095d1ff1e9c0c92609054a695fb7e';
