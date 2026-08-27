class PolicySectionModel {
  final String title;
  final String content;
  final List<String> points;
  final String? type;

  const PolicySectionModel({
    required this.title,
    required this.content,
    required this.points,
    this.type,
  });

  factory PolicySectionModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return PolicySectionModel(
      title: json['title'],
      content: json['content'],
      points: List<String>.from(
        json['points'] ?? [],
      ),
      type: json['type'],
    );
  }

  Map<String, dynamic> toJson() => {
        'title': title,
        'content': content,
        'points': points,
        'type': type,
      };
}