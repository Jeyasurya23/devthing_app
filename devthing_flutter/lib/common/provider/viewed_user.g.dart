// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'viewed_user.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ViewedUser)
final viewedUserProvider = ViewedUserFamily._();

final class ViewedUserProvider
    extends $AsyncNotifierProvider<ViewedUser, User?> {
  ViewedUserProvider._({
    required ViewedUserFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'viewedUserProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$viewedUserHash();

  @override
  String toString() {
    return r'viewedUserProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ViewedUser create() => ViewedUser();

  @override
  bool operator ==(Object other) {
    return other is ViewedUserProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$viewedUserHash() => r'496e903a5b99faa37f137a045e1a72d81c70e23e';

final class ViewedUserFamily extends $Family
    with
        $ClassFamilyOverride<
          ViewedUser,
          AsyncValue<User?>,
          User?,
          FutureOr<User?>,
          int
        > {
  ViewedUserFamily._()
    : super(
        retry: null,
        name: r'viewedUserProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ViewedUserProvider call(int userId) =>
      ViewedUserProvider._(argument: userId, from: this);

  @override
  String toString() => r'viewedUserProvider';
}

abstract class _$ViewedUser extends $AsyncNotifier<User?> {
  late final _$args = ref.$arg as int;
  int get userId => _$args;

  FutureOr<User?> build(int userId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<User?>, User?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<User?>, User?>,
              AsyncValue<User?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
