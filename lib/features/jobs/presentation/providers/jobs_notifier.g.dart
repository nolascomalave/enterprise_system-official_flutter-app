// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'jobs_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Acción de alta de puesto. La lista se refresca en segundo plano.

@ProviderFor(CreateJobNotifier)
final createJobProvider = CreateJobNotifierProvider._();

/// Acción de alta de puesto. La lista se refresca en segundo plano.
final class CreateJobNotifierProvider
    extends $AsyncNotifierProvider<CreateJobNotifier, void> {
  /// Acción de alta de puesto. La lista se refresca en segundo plano.
  CreateJobNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'createJobProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$createJobNotifierHash();

  @$internal
  @override
  CreateJobNotifier create() => CreateJobNotifier();
}

String _$createJobNotifierHash() => r'f6ec8b1869d7800f7d0f9ff78c190ea43e697af2';

/// Acción de alta de puesto. La lista se refresca en segundo plano.

abstract class _$CreateJobNotifier extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
