import 'package:devthing/features/auth/model/user_model.dart';
import 'package:devthing/features/screens/models/ai_answer_model.dart';
import 'package:devthing/features/screens/models/answer_model.dart';

class QuestionModel {
  final int id;
  final String title;
  final String description;
  final List<String> tags;
  final bool hasAiAnswer;
  final int votes;
  final bool isUpvoted;
  final int answers;
  final int views;
  final DateTime createdAt;
  final User user;
  final AiAnswerModel? aiAnswer;
  final List<AnswerModel> answerList;

  const QuestionModel({
    required this.id,
    required this.title,
    required this.description,
    required this.tags,
    required this.hasAiAnswer,
    required this.votes,
    required this.isUpvoted,
    required this.answers,
    required this.views,
    required this.createdAt,
    required this.user,
    this.aiAnswer,
    required this.answerList,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) {
    return QuestionModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      tags: List<String>.from(json['tags'] ?? []),
      hasAiAnswer: json['hasAiAnswer'] ?? false,
      votes: json['votes'] ?? 0,
      isUpvoted: json['upvoted'] ?? json['isUpvoted'] ?? false,
      answers: json['answers'] ?? 0,
      views: json['views'] ?? 0,
      createdAt: DateTime.parse(json['createdAt']),
      user: User.fromJson(json['user']),
      aiAnswer: json['aiAnswer'] != null
          ? AiAnswerModel.fromJson(json['aiAnswer'])
          : null,
      answerList: (json['answerList'] as List?)
              ?.map((e) => AnswerModel.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'tags': tags,
        'hasAiAnswer': hasAiAnswer,
        'votes': votes,
        'isUpvoted': isUpvoted,
        'answers': answers,
        'views': views,
        'createdAt': createdAt.toIso8601String(),
        'user': user.toJson(),
        'aiAnswer': aiAnswer?.toJson(),
        'answerList': answerList.map((e) => e.toJson()).toList(),
      };

  QuestionModel copyWith({
    int? id,
    String? title,
    String? description,
    List<String>? tags,
    bool? hasAiAnswer,
    int? votes,
    bool? isUpvoted,
    int? answers,
    int? views,
    DateTime? createdAt,
    User? user,
    AiAnswerModel? aiAnswer,
    List<AnswerModel>? answerList,
  }) {
    return QuestionModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      tags: tags ?? this.tags,
      hasAiAnswer: hasAiAnswer ?? this.hasAiAnswer,
      votes: votes ?? this.votes,
      isUpvoted: isUpvoted ?? this.isUpvoted,
      answers: answers ?? this.answers,
      views: views ?? this.views,
      createdAt: createdAt ?? this.createdAt,
      user: user ?? this.user,
      aiAnswer: aiAnswer ?? this.aiAnswer,
      answerList: answerList ?? this.answerList,
    );
  }
}