// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'question_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(QuestionsCache)
final questionsCacheProvider = QuestionsCacheProvider._();

final class QuestionsCacheProvider
    extends $NotifierProvider<QuestionsCache, Map<int, QuestionModel>> {
  QuestionsCacheProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'questionsCacheProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$questionsCacheHash();

  @$internal
  @override
  QuestionsCache create() => QuestionsCache();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<int, QuestionModel> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<int, QuestionModel>>(value),
    );
  }
}

String _$questionsCacheHash() => r'7564e8d9c7eee347c2914bc9cecb469521ccfeb9';

abstract class _$QuestionsCache extends $Notifier<Map<int, QuestionModel>> {
  Map<int, QuestionModel> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<Map<int, QuestionModel>, Map<int, QuestionModel>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Map<int, QuestionModel>, Map<int, QuestionModel>>,
              Map<int, QuestionModel>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(GetAllQuestionsController)
final getAllQuestionsControllerProvider = GetAllQuestionsControllerProvider._();

final class GetAllQuestionsControllerProvider
    extends
        $AsyncNotifierProvider<
          GetAllQuestionsController,
          List<QuestionModel>?
        > {
  GetAllQuestionsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getAllQuestionsControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getAllQuestionsControllerHash();

  @$internal
  @override
  GetAllQuestionsController create() => GetAllQuestionsController();
}

String _$getAllQuestionsControllerHash() =>
    r'b3cc88892b20e041c893965003bfcd5c61f2b619';

abstract class _$GetAllQuestionsController
    extends $AsyncNotifier<List<QuestionModel>?> {
  FutureOr<List<QuestionModel>?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<QuestionModel>?>, List<QuestionModel>?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<QuestionModel>?>,
                List<QuestionModel>?
              >,
              AsyncValue<List<QuestionModel>?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(GetQuestionController)
final getQuestionControllerProvider = GetQuestionControllerProvider._();

final class GetQuestionControllerProvider
    extends $AsyncNotifierProvider<GetQuestionController, QuestionModel?> {
  GetQuestionControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getQuestionControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getQuestionControllerHash();

  @$internal
  @override
  GetQuestionController create() => GetQuestionController();
}

String _$getQuestionControllerHash() =>
    r'29b4eb9d8738833c170482116b82dbf47eb037a3';

abstract class _$GetQuestionController extends $AsyncNotifier<QuestionModel?> {
  FutureOr<QuestionModel?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<QuestionModel?>, QuestionModel?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<QuestionModel?>, QuestionModel?>,
              AsyncValue<QuestionModel?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(GetMyQuestionsController)
final getMyQuestionsControllerProvider = GetMyQuestionsControllerProvider._();

final class GetMyQuestionsControllerProvider
    extends
        $AsyncNotifierProvider<GetMyQuestionsController, List<QuestionModel>?> {
  GetMyQuestionsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getMyQuestionsControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getMyQuestionsControllerHash();

  @$internal
  @override
  GetMyQuestionsController create() => GetMyQuestionsController();
}

String _$getMyQuestionsControllerHash() =>
    r'09f3e253ae930bd09a2373849ed3542c953558f8';

abstract class _$GetMyQuestionsController
    extends $AsyncNotifier<List<QuestionModel>?> {
  FutureOr<List<QuestionModel>?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<QuestionModel>?>, List<QuestionModel>?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<QuestionModel>?>,
                List<QuestionModel>?
              >,
              AsyncValue<List<QuestionModel>?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(GetUserQuestionsController)
final getUserQuestionsControllerProvider =
    GetUserQuestionsControllerProvider._();

final class GetUserQuestionsControllerProvider
    extends
        $AsyncNotifierProvider<
          GetUserQuestionsController,
          List<QuestionModel>?
        > {
  GetUserQuestionsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getUserQuestionsControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getUserQuestionsControllerHash();

  @$internal
  @override
  GetUserQuestionsController create() => GetUserQuestionsController();
}

String _$getUserQuestionsControllerHash() =>
    r'943c39827fab9d8282b7c5f6a13c8000bb7df89d';

abstract class _$GetUserQuestionsController
    extends $AsyncNotifier<List<QuestionModel>?> {
  FutureOr<List<QuestionModel>?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<QuestionModel>?>, List<QuestionModel>?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<QuestionModel>?>,
                List<QuestionModel>?
              >,
              AsyncValue<List<QuestionModel>?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(PostQuestionController)
final postQuestionControllerProvider = PostQuestionControllerProvider._();

final class PostQuestionControllerProvider
    extends $AsyncNotifierProvider<PostQuestionController, QuestionModel?> {
  PostQuestionControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'postQuestionControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$postQuestionControllerHash();

  @$internal
  @override
  PostQuestionController create() => PostQuestionController();
}

String _$postQuestionControllerHash() =>
    r'c0e9b9964182e3e608c61be125ab512b991c04c3';

abstract class _$PostQuestionController extends $AsyncNotifier<QuestionModel?> {
  FutureOr<QuestionModel?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<QuestionModel?>, QuestionModel?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<QuestionModel?>, QuestionModel?>,
              AsyncValue<QuestionModel?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(EditQuestionController)
final editQuestionControllerProvider = EditQuestionControllerProvider._();

final class EditQuestionControllerProvider
    extends $AsyncNotifierProvider<EditQuestionController, QuestionModel?> {
  EditQuestionControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'editQuestionControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$editQuestionControllerHash();

  @$internal
  @override
  EditQuestionController create() => EditQuestionController();
}

String _$editQuestionControllerHash() =>
    r'144d78a6a588de77a390eb9d8ebfa59893be4eb3';

abstract class _$EditQuestionController extends $AsyncNotifier<QuestionModel?> {
  FutureOr<QuestionModel?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<QuestionModel?>, QuestionModel?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<QuestionModel?>, QuestionModel?>,
              AsyncValue<QuestionModel?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(DeleteQuestionController)
final deleteQuestionControllerProvider = DeleteQuestionControllerProvider._();

final class DeleteQuestionControllerProvider
    extends $AsyncNotifierProvider<DeleteQuestionController, void> {
  DeleteQuestionControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deleteQuestionControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deleteQuestionControllerHash();

  @$internal
  @override
  DeleteQuestionController create() => DeleteQuestionController();
}

String _$deleteQuestionControllerHash() =>
    r'3acf4ea4d3dcd5528e70909b32ef72c8ebf16b02';

abstract class _$DeleteQuestionController extends $AsyncNotifier<void> {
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

@ProviderFor(PostAnswerController)
final postAnswerControllerProvider = PostAnswerControllerProvider._();

final class PostAnswerControllerProvider
    extends $AsyncNotifierProvider<PostAnswerController, AnswerModel?> {
  PostAnswerControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'postAnswerControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$postAnswerControllerHash();

  @$internal
  @override
  PostAnswerController create() => PostAnswerController();
}

String _$postAnswerControllerHash() =>
    r'fda418133e2dbc4dd2af768da4529e801a99df30';

abstract class _$PostAnswerController extends $AsyncNotifier<AnswerModel?> {
  FutureOr<AnswerModel?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<AnswerModel?>, AnswerModel?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AnswerModel?>, AnswerModel?>,
              AsyncValue<AnswerModel?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(EditAnswerController)
final editAnswerControllerProvider = EditAnswerControllerProvider._();

final class EditAnswerControllerProvider
    extends $AsyncNotifierProvider<EditAnswerController, AnswerModel?> {
  EditAnswerControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'editAnswerControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$editAnswerControllerHash();

  @$internal
  @override
  EditAnswerController create() => EditAnswerController();
}

String _$editAnswerControllerHash() =>
    r'13200c58f5e745754374d2dd1a9b159bafdc6720';

abstract class _$EditAnswerController extends $AsyncNotifier<AnswerModel?> {
  FutureOr<AnswerModel?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<AnswerModel?>, AnswerModel?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AnswerModel?>, AnswerModel?>,
              AsyncValue<AnswerModel?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(DeleteAnswerController)
final deleteAnswerControllerProvider = DeleteAnswerControllerProvider._();

final class DeleteAnswerControllerProvider
    extends $AsyncNotifierProvider<DeleteAnswerController, void> {
  DeleteAnswerControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deleteAnswerControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deleteAnswerControllerHash();

  @$internal
  @override
  DeleteAnswerController create() => DeleteAnswerController();
}

String _$deleteAnswerControllerHash() =>
    r'dd31a66f36ded4d7405aa8e00ee6923e761e5676';

abstract class _$DeleteAnswerController extends $AsyncNotifier<void> {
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

@ProviderFor(GetAnsweredQuestionsController)
final getAnsweredQuestionsControllerProvider =
    GetAnsweredQuestionsControllerProvider._();

final class GetAnsweredQuestionsControllerProvider
    extends
        $AsyncNotifierProvider<
          GetAnsweredQuestionsController,
          List<QuestionModel>?
        > {
  GetAnsweredQuestionsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getAnsweredQuestionsControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getAnsweredQuestionsControllerHash();

  @$internal
  @override
  GetAnsweredQuestionsController create() => GetAnsweredQuestionsController();
}

String _$getAnsweredQuestionsControllerHash() =>
    r'c4af4f8db7293e14b214a03544b0d9f9ad65e9f6';

abstract class _$GetAnsweredQuestionsController
    extends $AsyncNotifier<List<QuestionModel>?> {
  FutureOr<List<QuestionModel>?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<QuestionModel>?>, List<QuestionModel>?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<QuestionModel>?>,
                List<QuestionModel>?
              >,
              AsyncValue<List<QuestionModel>?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(ToggleAnswerUpvoteController)
final toggleAnswerUpvoteControllerProvider =
    ToggleAnswerUpvoteControllerProvider._();

final class ToggleAnswerUpvoteControllerProvider
    extends $AsyncNotifierProvider<ToggleAnswerUpvoteController, AnswerModel?> {
  ToggleAnswerUpvoteControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'toggleAnswerUpvoteControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$toggleAnswerUpvoteControllerHash();

  @$internal
  @override
  ToggleAnswerUpvoteController create() => ToggleAnswerUpvoteController();
}

String _$toggleAnswerUpvoteControllerHash() =>
    r'f24ac9d4614b00665479641f81218aa29e091b53';

abstract class _$ToggleAnswerUpvoteController
    extends $AsyncNotifier<AnswerModel?> {
  FutureOr<AnswerModel?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<AnswerModel?>, AnswerModel?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<AnswerModel?>, AnswerModel?>,
              AsyncValue<AnswerModel?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(ToggleQuestionUpvoteController)
final toggleQuestionUpvoteControllerProvider =
    ToggleQuestionUpvoteControllerProvider._();

final class ToggleQuestionUpvoteControllerProvider
    extends
        $AsyncNotifierProvider<ToggleQuestionUpvoteController, QuestionModel?> {
  ToggleQuestionUpvoteControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'toggleQuestionUpvoteControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$toggleQuestionUpvoteControllerHash();

  @$internal
  @override
  ToggleQuestionUpvoteController create() => ToggleQuestionUpvoteController();
}

String _$toggleQuestionUpvoteControllerHash() =>
    r'474cca25af645ec215e1def947040ff60c8a864f';

abstract class _$ToggleQuestionUpvoteController
    extends $AsyncNotifier<QuestionModel?> {
  FutureOr<QuestionModel?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<QuestionModel?>, QuestionModel?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<QuestionModel?>, QuestionModel?>,
              AsyncValue<QuestionModel?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(GetQuestionsByUserIdController)
final getQuestionsByUserIdControllerProvider =
    GetQuestionsByUserIdControllerFamily._();

final class GetQuestionsByUserIdControllerProvider
    extends
        $AsyncNotifierProvider<
          GetQuestionsByUserIdController,
          List<QuestionModel>?
        > {
  GetQuestionsByUserIdControllerProvider._({
    required GetQuestionsByUserIdControllerFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'getQuestionsByUserIdControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$getQuestionsByUserIdControllerHash();

  @override
  String toString() {
    return r'getQuestionsByUserIdControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  GetQuestionsByUserIdController create() => GetQuestionsByUserIdController();

  @override
  bool operator ==(Object other) {
    return other is GetQuestionsByUserIdControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$getQuestionsByUserIdControllerHash() =>
    r'56d60653e4c9f93a3a190d7a9576b1485e235bb4';

final class GetQuestionsByUserIdControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          GetQuestionsByUserIdController,
          AsyncValue<List<QuestionModel>?>,
          List<QuestionModel>?,
          FutureOr<List<QuestionModel>?>,
          int
        > {
  GetQuestionsByUserIdControllerFamily._()
    : super(
        retry: null,
        name: r'getQuestionsByUserIdControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  GetQuestionsByUserIdControllerProvider call(int userId) =>
      GetQuestionsByUserIdControllerProvider._(argument: userId, from: this);

  @override
  String toString() => r'getQuestionsByUserIdControllerProvider';
}

abstract class _$GetQuestionsByUserIdController
    extends $AsyncNotifier<List<QuestionModel>?> {
  late final _$args = ref.$arg as int;
  int get userId => _$args;

  FutureOr<List<QuestionModel>?> build(int userId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<QuestionModel>?>, List<QuestionModel>?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<QuestionModel>?>,
                List<QuestionModel>?
              >,
              AsyncValue<List<QuestionModel>?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}

@ProviderFor(GetAnsweredQuestionsByUserIdController)
final getAnsweredQuestionsByUserIdControllerProvider =
    GetAnsweredQuestionsByUserIdControllerFamily._();

final class GetAnsweredQuestionsByUserIdControllerProvider
    extends
        $AsyncNotifierProvider<
          GetAnsweredQuestionsByUserIdController,
          List<QuestionModel>?
        > {
  GetAnsweredQuestionsByUserIdControllerProvider._({
    required GetAnsweredQuestionsByUserIdControllerFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'getAnsweredQuestionsByUserIdControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() =>
      _$getAnsweredQuestionsByUserIdControllerHash();

  @override
  String toString() {
    return r'getAnsweredQuestionsByUserIdControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  GetAnsweredQuestionsByUserIdController create() =>
      GetAnsweredQuestionsByUserIdController();

  @override
  bool operator ==(Object other) {
    return other is GetAnsweredQuestionsByUserIdControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$getAnsweredQuestionsByUserIdControllerHash() =>
    r'efe8fcf358ba5bbd48403fb34283354a090a5ad5';

final class GetAnsweredQuestionsByUserIdControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          GetAnsweredQuestionsByUserIdController,
          AsyncValue<List<QuestionModel>?>,
          List<QuestionModel>?,
          FutureOr<List<QuestionModel>?>,
          int
        > {
  GetAnsweredQuestionsByUserIdControllerFamily._()
    : super(
        retry: null,
        name: r'getAnsweredQuestionsByUserIdControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  GetAnsweredQuestionsByUserIdControllerProvider call(int userId) =>
      GetAnsweredQuestionsByUserIdControllerProvider._(
        argument: userId,
        from: this,
      );

  @override
  String toString() => r'getAnsweredQuestionsByUserIdControllerProvider';
}

abstract class _$GetAnsweredQuestionsByUserIdController
    extends $AsyncNotifier<List<QuestionModel>?> {
  late final _$args = ref.$arg as int;
  int get userId => _$args;

  FutureOr<List<QuestionModel>?> build(int userId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<QuestionModel>?>, List<QuestionModel>?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<QuestionModel>?>,
                List<QuestionModel>?
              >,
              AsyncValue<List<QuestionModel>?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
