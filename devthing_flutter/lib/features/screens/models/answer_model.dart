import 'package:devthing/features/auth/model/user_model.dart';

class AnswerModel {
  final int id;
  final User user;
  final String answer;
  final int upvotes;
  final bool isUpvoted;
  final DateTime createdAt;

  AnswerModel({
    required this.id,
    required this.user,
    required this.answer,
    required this.upvotes,
    required this.isUpvoted,
    required this.createdAt,
  });

  factory AnswerModel.fromJson(Map<String, dynamic> json) {
    return AnswerModel(
      id: json['id'],
      user: User.fromJson(json['user']),
      answer: json['answer'],
      upvotes: json['upvotes'] ?? 0,
      isUpvoted: json['upvoted'] ?? json['isUpvoted'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'user': user.toJson(),
    'answer': answer,
    'upvotes': upvotes,
    'isUpvoted': isUpvoted,
    'createdAt': createdAt.toIso8601String(),
  };

  AnswerModel copyWith({
    int? id,
    User? user,
    String? answer,
    int? upvotes,
    bool? isUpvoted,
    DateTime? createdAt,
  }) {
    return AnswerModel(
      id: id ?? this.id,
      user: user ?? this.user,
      answer: answer ?? this.answer,
      upvotes: upvotes ?? this.upvotes,
      isUpvoted: isUpvoted ?? this.isUpvoted,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
