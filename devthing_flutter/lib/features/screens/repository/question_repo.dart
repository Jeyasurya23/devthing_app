import 'package:devthing/common/model/failure.dart';
import 'package:devthing/common/network/api_endpoints.dart';
import 'package:devthing/common/network/network.dart';
import 'package:devthing/common/network/types.dart';
import 'package:devthing/features/screens/models/question_model.dart';
import 'package:devthing/features/screens/models/answer_model.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'question_repo.g.dart';

@Riverpod(keepAlive: true)
QuestionRepository questionRepository(Ref ref) =>
    QuestionRepository(networkRepository: ref.watch(networkRepositoryProvider));

class QuestionRepository {
  final NetworkRepository _networkRepository;

  QuestionRepository({required this._networkRepository});

  //────────────────── Questions ──────────────────

  FutureEither<List<QuestionModel>> getAllQuestions() async {
    final result = await _networkRepository.getRequest(
      url: ApiEndpoints.questions,
    );

    return result.fold((failure) => Left(failure), (response) {
      try {
        final list = (response.data as List)
            .map((e) => QuestionModel.fromJson(e))
            .toList();
        return Right(list);
      } catch (_) {
        return Left(const Failure(message: "Failed to parse questions"));
      }
    });
  }

  FutureEither<QuestionModel> getQuestion(int id) async {
    final result = await _networkRepository.getRequest(
      url: '${ApiEndpoints.questions}/$id',
    );

    return result.fold((failure) => Left(failure), (response) {
      try {
        return Right(QuestionModel.fromJson(response.data));
      } catch (_) {
        return Left(const Failure(message: "Failed to parse question"));
      }
    });
  }

  FutureEither<List<QuestionModel>> getMyQuestions() async {
    final result = await _networkRepository.getRequest(
      url: ApiEndpoints.myQuestions,
    );

    return result.fold((failure) => Left(failure), (response) {
      try {
        final list = (response.data as List)
            .map((e) => QuestionModel.fromJson(e))
            .toList();
        return Right(list);
      } catch (_) {
        return Left(const Failure(message: "Failed to parse questions"));
      }
    });
  }

  FutureEither<List<QuestionModel>> getUserQuestions(int userId) async {
    final result = await _networkRepository.getRequest(
      url: '${ApiEndpoints.questions}/user/$userId',
    );

    return result.fold((failure) => Left(failure), (response) {
      try {
        final list = (response.data as List)
            .map((e) => QuestionModel.fromJson(e))
            .toList();
        return Right(list);
      } catch (_) {
        return Left(const Failure(message: "Failed to parse questions"));
      }
    });
  }

  FutureEither<QuestionModel> postQuestion({
    required String title,
    required String description,
    required List<String> tags,
    required bool hasAiAnswer,
  }) async {
    final result = await _networkRepository.postRequest(
      url: ApiEndpoints.questions,
      body: {
        'title': title,
        'description': description,
        'tags': tags,
        'hasAiAnswer': hasAiAnswer,
      },
    );

    return result.fold(
      (failure) {
        return Left(failure);
      },
      (response) {
        try {
          return Right(QuestionModel.fromJson(response.data));
        } catch (e) {
          return Left(const Failure(message: "Failed to parse question"));
        }
      },
    );
  }

  FutureEither<QuestionModel> editQuestion({
    required int id,
    String? title,
    String? description,
    List<String>? tags,
  }) async {
    final result = await _networkRepository.putRequest(
      url: '${ApiEndpoints.questions}/$id',
      body: {'title': title, 'description': description, 'tags': tags}
        ..removeWhere((_, v) => v == null),
    );

    return result.fold((failure) => Left(failure), (response) {
      try {
        return Right(QuestionModel.fromJson(response.data));
      } catch (_) {
        return Left(const Failure(message: "Failed to parse question"));
      }
    });
  }

  FutureEither<void> deleteQuestion(int id) async {
    final result = await _networkRepository.deleteRequest(
      url: '${ApiEndpoints.questions}/$id',
      body: {},
    );

    return result.fold(Left.new, (_) => const Right(null));
  }

  FutureEither<QuestionModel> toggleQuestionUpvote(int questionId) async {
    final result = await _networkRepository.postRequest(
      url: '${ApiEndpoints.questions}/$questionId/upvote',
      body: {},
    );

    return result.fold((failure) => Left(failure), (response) {
      try {
        return Right(QuestionModel.fromJson(response.data));
      } catch (_) {
        return Left(const Failure(message: "Failed to upvote question"));
      }
    });
  }

  // ────────────────── Answers ──────────────────

  FutureEither<AnswerModel> postAnswer({
    required int questionId,
    required String answer,
  }) async {
    final result = await _networkRepository.postRequest(
      url: '${ApiEndpoints.questions}/$questionId/answers',
      body: {'answer': answer},
    );

    return result.fold((failure) => Left(failure), (response) {
      try {
        return Right(AnswerModel.fromJson(response.data));
      } catch (_) {
        return Left(const Failure(message: "Failed to parse answer"));
      }
    });
  }

  FutureEither<AnswerModel> editAnswer({
    required int answerId,
    required String answer,
  }) async {
    final result = await _networkRepository.putRequest(
      url: '${ApiEndpoints.answers}/$answerId',
      body: {'answer': answer},
    );

    return result.fold((failure) => Left(failure), (response) {
      try {
        return Right(AnswerModel.fromJson(response.data));
      } catch (_) {
        return Left(const Failure(message: "Failed to parse answer"));
      }
    });
  }

  FutureEither<void> deleteAnswer(int answerId) async {
    final result = await _networkRepository.deleteRequest(
      url: '${ApiEndpoints.answers}/$answerId',
      body: {},
    );

    return result.fold(Left.new, (_) => const Right(null));
  }

  FutureEither<List<QuestionModel>> getAnsweredQuestions() async {
    final result = await _networkRepository.getRequest(
      url: ApiEndpoints.answeredQuestions,
    );

    return result.fold((failure) => Left(failure), (response) {
      try {
        final list = (response.data as List)
            .map((e) => QuestionModel.fromJson(e))
            .toList();
        return Right(list);
      } catch (_) {
        return Left(
          const Failure(message: "Failed to parse answered questions"),
        );
      }
    });
  }

  FutureEither<List<QuestionModel>> getUserAnsweredQuestions(int userId) async {
    final result = await _networkRepository.getRequest(
      url: '/api/user/$userId/answered',
    );

    return result.fold((failure) => Left(failure), (response) {
      try {
        final list = (response.data as List)
            .map((e) => QuestionModel.fromJson(e))
            .toList();
        return Right(list);
      } catch (_) {
        return Left(const Failure(message: "Failed to parse questions"));
      }
    });
  }

  FutureEither<AnswerModel> toggleAnswerUpvote(int answerId) async {
    final result = await _networkRepository.postRequest(
      url: '${ApiEndpoints.answers}/$answerId/upvote',
      body: {},
    );

    return result.fold((failure) => Left(failure), (response) {
      try {
        return Right(AnswerModel.fromJson(response.data));
      } catch (_) {
        return Left(const Failure(message: "Failed to upvote answer"));
      }
    });
  }
}
