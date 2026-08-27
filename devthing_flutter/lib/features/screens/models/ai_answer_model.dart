class AiAnswerModel {
  final int id;
  final String answer;
  final DateTime createdAt;

  AiAnswerModel({
    required this.id,
    required this.answer,
    required this.createdAt,
  });

  factory AiAnswerModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return AiAnswerModel(
      id: json['id'],
      answer: json['answer'],
      createdAt: DateTime.parse(
        json['createdAt'],
      ),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'answer': answer,
    'createdAt': createdAt.toIso8601String(),
  };
}