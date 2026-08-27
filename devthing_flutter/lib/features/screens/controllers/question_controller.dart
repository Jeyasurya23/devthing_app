import 'package:devthing/features/screens/repository/question_repo.dart';
import 'package:devthing/features/screens/models/answer_model.dart';
import 'package:devthing/features/screens/models/question_model.dart';
import 'package:devthing/features/auth/model/user_model.dart';
import 'package:devthing/common/provider/current_user.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'question_controller.g.dart';

// Helper to apply current user profile updates reactively
QuestionModel _applyUserToQuestion(QuestionModel q, User? currentUser) {
  if (currentUser == null) return q;
  var changed = false;
  var updatedUser = q.user;
  if (q.user.id == currentUser.id && q.user != currentUser) {
    updatedUser = currentUser;
    changed = true;
  }
  final updatedAnswers = q.answerList.map((a) {
    if (a.user.id == currentUser.id && a.user != currentUser) {
      changed = true;
      return AnswerModel(
        id: a.id,
        user: currentUser,
        answer: a.answer,
        upvotes: a.upvotes,
        isUpvoted: a.isUpvoted,
        createdAt: a.createdAt,
      );
    }
    return a;
  }).toList();

  if (changed) {
    return q.copyWith(user: updatedUser, answerList: updatedAnswers);
  }
  return q;
}

// ─────────────────── Questions Cache (Single Source of Truth) ───────────────────

@Riverpod(keepAlive: true)
class QuestionsCache extends _$QuestionsCache {
  @override
  Map<int, QuestionModel> build() => {};

  void updateQuestions(List<QuestionModel> list) {
    state = {...state, for (final q in list) q.id: q};
  }

  void updateQuestion(QuestionModel q) {
    state = {...state, q.id: q};
  }

  void deleteQuestion(int id) {
    final next = {...state}..remove(id);
    state = next;
  }

  void addAnswer(int questionId, AnswerModel answer) {
    final q = state[questionId];
    if (q != null) {
      if (!q.answerList.any((a) => a.id == answer.id)) {
        state = {
          ...state,
          questionId: q.copyWith(
            answers: q.answers + 1,
            answerList: [...q.answerList, answer],
          ),
        };
      }
    }
  }

  void updateAnswer(AnswerModel answer) {
    var foundQuestionId = -1;
    QuestionModel? foundQ;
    for (final entry in state.entries) {
      if (entry.value.answerList.any((a) => a.id == answer.id)) {
        foundQuestionId = entry.key;
        foundQ = entry.value;
        break;
      }
    }
    if (foundQ != null) {
      state = {
        ...state,
        foundQuestionId: foundQ.copyWith(
          answerList: foundQ.answerList.map((a) => a.id == answer.id ? answer : a).toList(),
        ),
      };
    }
  }

  void deleteAnswer(int answerId) {
    var foundQuestionId = -1;
    QuestionModel? foundQ;
    for (final entry in state.entries) {
      if (entry.value.answerList.any((a) => a.id == answerId)) {
        foundQuestionId = entry.key;
        foundQ = entry.value;
        break;
      }
    }
    if (foundQ != null) {
      state = {
        ...state,
        foundQuestionId: foundQ.copyWith(
          answers: (foundQ.answers - 1).clamp(0, 99999),
          answerList: foundQ.answerList.where((a) => a.id != answerId).toList(),
        ),
      };
    }
  }
}

// ─────────────────── Get All Questions ───────────────────

@Riverpod(keepAlive: true)
class GetAllQuestionsController extends _$GetAllQuestionsController {
  List<int>? _questionIds;
  Future<void>? _activeFetch;

  @override
  FutureOr<List<QuestionModel>?> build() {
    final cache = ref.watch(questionsCacheProvider);
    final ids = _questionIds;
    if (ids == null) return null;
    final currentUser = ref.watch(currentUserProvider);
    return ids.map((id) {
      final q = cache[id];
      if (q == null) return null;
      return _applyUserToQuestion(q, currentUser);
    }).whereType<QuestionModel>().toList();
  }

  Future<void> getAllQuestions() async {
    if (_activeFetch != null) return _activeFetch!;
    _activeFetch = _doGetAllQuestions();
    try {
      await _activeFetch;
    } finally {
      _activeFetch = null;
    }
  }

  Future<void> _doGetAllQuestions() async {
    final hasCache = state.hasValue && state.value != null;
    if (!hasCache) {
      state = const AsyncLoading();
    }

    final result = await ref.read(questionRepositoryProvider).getAllQuestions();

    if (!ref.mounted) return;
    result.fold(
      (failure) {
        if (!hasCache) {
          state = AsyncError(failure, StackTrace.current);
        }
      },
      (data) {
        ref.read(questionsCacheProvider.notifier).updateQuestions(data);
        _questionIds = data.map((q) => q.id).toList();
        state = AsyncData(data);
      },
    );
  }

  void addQuestionId(int id) {
    final ids = _questionIds;
    if (ids != null && !ids.contains(id)) {
      _questionIds = [id, ...ids];
      final cache = ref.read(questionsCacheProvider);
      final list = _questionIds!.map((i) => cache[i]).whereType<QuestionModel>().toList();
      state = AsyncData(list);
    }
  }

  void removeQuestionId(int id) {
    final ids = _questionIds;
    if (ids != null && ids.contains(id)) {
      _questionIds = ids.where((x) => x != id).toList();
      final cache = ref.read(questionsCacheProvider);
      final list = _questionIds!.map((i) => cache[i]).whereType<QuestionModel>().toList();
      state = AsyncData(list);
    }
  }
}

// ─────────────────── Get Single Question ───────────────────

@Riverpod(keepAlive: true)
class GetQuestionController extends _$GetQuestionController {
  int? _questionId;
  Future<void>? _activeFetch;

  @override
  FutureOr<QuestionModel?> build() {
    final cache = ref.watch(questionsCacheProvider);
    final id = _questionId;
    if (id == null) return null;
    final q = cache[id];
    if (q == null) return null;
    final currentUser = ref.watch(currentUserProvider);
    return _applyUserToQuestion(q, currentUser);
  }

  Future<void> getQuestion(int id) async {
    _questionId = id;
    if (_activeFetch != null) return _activeFetch!;
    _activeFetch = _doGetQuestion(id);
    try {
      await _activeFetch;
    } finally {
      _activeFetch = null;
    }
  }

  Future<void> _doGetQuestion(int id) async {
    final hasCache = state.hasValue && state.value != null && state.value!.id == id;
    if (!hasCache) {
      state = const AsyncLoading();
    }

    final result = await ref.read(questionRepositoryProvider).getQuestion(id);

    if (!ref.mounted) return;
    result.fold(
      (failure) {
        if (!hasCache) {
          state = AsyncError(failure, StackTrace.current);
        }
      },
      (data) {
        ref.read(questionsCacheProvider.notifier).updateQuestion(data);
        state = AsyncData(data);
      },
    );
  }
}

// ─────────────────── Get My Questions ───────────────────

@Riverpod(keepAlive: true)
class GetMyQuestionsController extends _$GetMyQuestionsController {
  List<int>? _questionIds;
  Future<void>? _activeFetch;

  @override
  FutureOr<List<QuestionModel>?> build() {
    final cache = ref.watch(questionsCacheProvider);
    final ids = _questionIds;
    if (ids == null) return null;
    final currentUser = ref.watch(currentUserProvider);
    return ids.map((id) {
      final q = cache[id];
      if (q == null) return null;
      return _applyUserToQuestion(q, currentUser);
    }).whereType<QuestionModel>().toList();
  }

  Future<void> getMyQuestions() async {
    if (_activeFetch != null) return _activeFetch!;
    _activeFetch = _doGetMyQuestions();
    try {
      await _activeFetch;
    } finally {
      _activeFetch = null;
    }
  }

  Future<void> _doGetMyQuestions() async {
    final hasCache = state.hasValue && state.value != null;
    if (!hasCache) {
      state = const AsyncLoading();
    }

    final result = await ref.read(questionRepositoryProvider).getMyQuestions();

    if (!ref.mounted) return;
    result.fold(
      (failure) {
        if (!hasCache) {
          state = AsyncError(failure, StackTrace.current);
        }
      },
      (data) {
        ref.read(questionsCacheProvider.notifier).updateQuestions(data);
        _questionIds = data.map((q) => q.id).toList();
        state = AsyncData(data);
      },
    );
  }

  void addQuestionId(int id) {
    final ids = _questionIds;
    if (ids != null && !ids.contains(id)) {
      _questionIds = [id, ...ids];
      final cache = ref.read(questionsCacheProvider);
      final list = _questionIds!.map((i) => cache[i]).whereType<QuestionModel>().toList();
      state = AsyncData(list);
    }
  }

  void removeQuestionId(int id) {
    final ids = _questionIds;
    if (ids != null && ids.contains(id)) {
      _questionIds = ids.where((x) => x != id).toList();
      final cache = ref.read(questionsCacheProvider);
      final list = _questionIds!.map((i) => cache[i]).whereType<QuestionModel>().toList();
      state = AsyncData(list);
    }
  }
}

// ─────────────────── Get User Questions ───────────────────

@Riverpod(keepAlive: true)
class GetUserQuestionsController extends _$GetUserQuestionsController {
  List<int>? _questionIds;
  Future<void>? _activeFetch;

  @override
  FutureOr<List<QuestionModel>?> build() {
    final cache = ref.watch(questionsCacheProvider);
    final ids = _questionIds;
    if (ids == null) return null;
    final currentUser = ref.watch(currentUserProvider);
    return ids.map((id) {
      final q = cache[id];
      if (q == null) return null;
      return _applyUserToQuestion(q, currentUser);
    }).whereType<QuestionModel>().toList();
  }

  Future<void> getUserQuestions(int userId) async {
    if (_activeFetch != null) return _activeFetch!;
    _activeFetch = _doGetUserQuestions(userId);
    try {
      await _activeFetch;
    } finally {
      _activeFetch = null;
    }
  }

  Future<void> _doGetUserQuestions(int userId) async {
    final hasCache = state.hasValue && state.value != null;
    if (!hasCache) {
      state = const AsyncLoading();
    }

    final result = await ref
        .read(questionRepositoryProvider)
        .getUserQuestions(userId);

    if (!ref.mounted) return;
    result.fold(
      (failure) {
        if (!hasCache) {
          state = AsyncError(failure, StackTrace.current);
        }
      },
      (data) {
        ref.read(questionsCacheProvider.notifier).updateQuestions(data);
        _questionIds = data.map((q) => q.id).toList();
        state = AsyncData(data);
      },
    );
  }

  void addQuestionId(int id) {
    final ids = _questionIds;
    if (ids != null && !ids.contains(id)) {
      _questionIds = [id, ...ids];
      final cache = ref.read(questionsCacheProvider);
      final list = _questionIds!.map((i) => cache[i]).whereType<QuestionModel>().toList();
      state = AsyncData(list);
    }
  }

  void removeQuestionId(int id) {
    final ids = _questionIds;
    if (ids != null && ids.contains(id)) {
      _questionIds = ids.where((x) => x != id).toList();
      final cache = ref.read(questionsCacheProvider);
      final list = _questionIds!.map((i) => cache[i]).whereType<QuestionModel>().toList();
      state = AsyncData(list);
    }
  }
}

// ─────────────────── Post Question ───────────────────

@Riverpod(keepAlive: true)
class PostQuestionController extends _$PostQuestionController {
  @override
  FutureOr<QuestionModel?> build() => null;

  Future<void> postQuestion({
    required String title,
    required String description,
    required List<String> tags,
    required bool hasAiAnswer,
  }) async {
    state = const AsyncLoading();

    final result = await ref
        .read(questionRepositoryProvider)
        .postQuestion(
          title: title,
          description: description,
          tags: tags,
          hasAiAnswer: hasAiAnswer,
        );

    if (!ref.mounted) return;
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      (data) {
        ref.read(questionsCacheProvider.notifier).updateQuestion(data);
        ref.read(getAllQuestionsControllerProvider.notifier).addQuestionId(data.id);
        ref.read(getMyQuestionsControllerProvider.notifier).addQuestionId(data.id);
        final currentUserId = ref.read(currentUserProvider)?.id;
        if (currentUserId != null) {
          ref.read(getUserQuestionsControllerProvider.notifier).addQuestionId(data.id);
        }
        return AsyncData(data);
      },
    );
  }
}

// ─────────────────── Edit Question ───────────────────

@Riverpod(keepAlive: true)
class EditQuestionController extends _$EditQuestionController {
  @override
  FutureOr<QuestionModel?> build() => null;

  Future<void> editQuestion({
    required int id,
    String? title,
    String? description,
    List<String>? tags,
  }) async {
    state = const AsyncLoading();

    final result = await ref
        .read(questionRepositoryProvider)
        .editQuestion(
          id: id,
          title: title,
          description: description,
          tags: tags,
        );

    if (!ref.mounted) return;
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      (data) {
        ref.read(questionsCacheProvider.notifier).updateQuestion(data);
        return AsyncData(data);
      },
    );
  }
}

// ─────────────────── Delete Question ───────────────────

@Riverpod(keepAlive: true)
class DeleteQuestionController extends _$DeleteQuestionController {
  @override
  FutureOr<void> build() => null;

  Future<void> deleteQuestion(int id) async {
    state = const AsyncLoading();

    final result = await ref
        .read(questionRepositoryProvider)
        .deleteQuestion(id);

    if (!ref.mounted) return;
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      (_) {
        ref.read(questionsCacheProvider.notifier).deleteQuestion(id);
        ref.read(getAllQuestionsControllerProvider.notifier).removeQuestionId(id);
        ref.read(getMyQuestionsControllerProvider.notifier).removeQuestionId(id);
        ref.read(getAnsweredQuestionsControllerProvider.notifier).removeQuestionId(id);
        ref.read(getUserQuestionsControllerProvider.notifier).removeQuestionId(id);
        return const AsyncData(null);
      },
    );
  }
}

// ─────────────────── Post Answer ───────────────────

@Riverpod(keepAlive: true)
class PostAnswerController extends _$PostAnswerController {
  @override
  FutureOr<AnswerModel?> build() => null;

  Future<void> postAnswer({
    required int questionId,
    required String answer,
  }) async {
    state = const AsyncLoading();

    final result = await ref
        .read(questionRepositoryProvider)
        .postAnswer(questionId: questionId, answer: answer);

    if (!ref.mounted) return;
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      (data) {
        ref.read(questionsCacheProvider.notifier).addAnswer(questionId, data);
        ref.read(getAnsweredQuestionsControllerProvider.notifier).addQuestionId(questionId);
        return AsyncData(data);
      },
    );
  }
}

// ─────────────────── Edit Answer ───────────────────

@Riverpod(keepAlive: true)
class EditAnswerController extends _$EditAnswerController {
  @override
  FutureOr<AnswerModel?> build() => null;

  Future<void> editAnswer({
    required int answerId,
    required String answer,
  }) async {
    state = const AsyncLoading();

    final result = await ref
        .read(questionRepositoryProvider)
        .editAnswer(answerId: answerId, answer: answer);

    if (!ref.mounted) return;
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      (data) {
        ref.read(questionsCacheProvider.notifier).updateAnswer(data);
        return AsyncData(data);
      },
    );
  }
}

// ─────────────────── Delete Answer ───────────────────

@Riverpod(keepAlive: true)
class DeleteAnswerController extends _$DeleteAnswerController {
  @override
  FutureOr<void> build() => null;

  Future<void> deleteAnswer(int answerId) async {
    state = const AsyncLoading();

    final result = await ref
        .read(questionRepositoryProvider)
        .deleteAnswer(answerId);

    if (!ref.mounted) return;
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      (_) {
        ref.read(questionsCacheProvider.notifier).deleteAnswer(answerId);
        return const AsyncData(null);
      },
    );
  }
}

// ─────────────────── Get Answered Questions ───────────────────

@Riverpod(keepAlive: true)
class GetAnsweredQuestionsController extends _$GetAnsweredQuestionsController {
  List<int>? _questionIds;
  Future<void>? _activeFetch;

  @override
  FutureOr<List<QuestionModel>?> build() {
    final cache = ref.watch(questionsCacheProvider);
    final ids = _questionIds;
    if (ids == null) return null;
    final currentUser = ref.watch(currentUserProvider);
    return ids.map((id) {
      final q = cache[id];
      if (q == null) return null;
      return _applyUserToQuestion(q, currentUser);
    }).whereType<QuestionModel>().toList();
  }

  Future<void> getAnsweredQuestions() async {
    if (_activeFetch != null) return _activeFetch!;
    _activeFetch = _doGetAnsweredQuestions();
    try {
      await _activeFetch;
    } finally {
      _activeFetch = null;
    }
  }

  Future<void> _doGetAnsweredQuestions() async {
    final hasCache = state.hasValue && state.value != null;
    if (!hasCache) {
      state = const AsyncLoading();
    }

    final result = await ref
        .read(questionRepositoryProvider)
        .getAnsweredQuestions();

    if (!ref.mounted) return;
    result.fold(
      (failure) {
        if (!hasCache) {
          state = AsyncError(failure, StackTrace.current);
        }
      },
      (data) {
        ref.read(questionsCacheProvider.notifier).updateQuestions(data);
        _questionIds = data.map((q) => q.id).toList();
        state = AsyncData(data);
      },
    );
  }

  void addQuestionId(int id) {
    final ids = _questionIds;
    if (ids != null && !ids.contains(id)) {
      _questionIds = [id, ...ids];
      final cache = ref.read(questionsCacheProvider);
      final list = _questionIds!.map((i) => cache[i]).whereType<QuestionModel>().toList();
      state = AsyncData(list);
    }
  }

  void removeQuestionId(int id) {
    final ids = _questionIds;
    if (ids != null && ids.contains(id)) {
      _questionIds = ids.where((x) => x != id).toList();
      final cache = ref.read(questionsCacheProvider);
      final list = _questionIds!.map((i) => cache[i]).whereType<QuestionModel>().toList();
      state = AsyncData(list);
    }
  }
}

// ─────────────────── Toggle Answer Upvote ───────────────────

@Riverpod(keepAlive: true)
class ToggleAnswerUpvoteController extends _$ToggleAnswerUpvoteController {
  @override
  FutureOr<AnswerModel?> build() => null;

  Future<void> toggleUpvote(int answerId) async {
    final result = await ref
        .read(questionRepositoryProvider)
        .toggleAnswerUpvote(answerId);

    if (!ref.mounted) return;
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      (data) {
        ref.read(questionsCacheProvider.notifier).updateAnswer(data);
        return AsyncData(data);
      },
    );
  }
}

// ─────────────────── Toggle Question Upvote ───────────────────

@Riverpod(keepAlive: true)
class ToggleQuestionUpvoteController extends _$ToggleQuestionUpvoteController {
  @override
  FutureOr<QuestionModel?> build() => null;

  Future<void> toggleUpvote(int questionId) async {
    final result = await ref
        .read(questionRepositoryProvider)
        .toggleQuestionUpvote(questionId);

    if (!ref.mounted) return;
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      (data) {
        ref.read(questionsCacheProvider.notifier).updateQuestion(data);
        return AsyncData(data);
      },
    );
  }
}

// ─────────────────── Get Questions By User Id (public profile) ───────────────────

@riverpod
class GetQuestionsByUserIdController extends _$GetQuestionsByUserIdController {
  @override
  FutureOr<List<QuestionModel>?> build(int userId) => null;

  Future<void> fetch() async {
    state = const AsyncLoading();

    final result = await ref
        .read(questionRepositoryProvider)
        .getUserQuestions(userId);

    if (!ref.mounted) return;
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      (data) {
        ref.read(questionsCacheProvider.notifier).updateQuestions(data);
        return AsyncData(data);
      },
    );
  }
}

// ─────────────────── Get Answered Questions By User Id (public profile) ───────────────────

@riverpod
class GetAnsweredQuestionsByUserIdController
    extends _$GetAnsweredQuestionsByUserIdController {
  @override
  FutureOr<List<QuestionModel>?> build(int userId) => null;

  Future<void> fetch() async {
    state = const AsyncLoading();

    final result = await ref
        .read(questionRepositoryProvider)
        .getUserAnsweredQuestions(userId);

    if (!ref.mounted) return;
    state = result.fold(
      (failure) => AsyncError(failure, StackTrace.current),
      (data) {
        ref.read(questionsCacheProvider.notifier).updateQuestions(data);
        return AsyncData(data);
      },
    );
  }
}