class ContributionData {
  final int questions;
  final int answers;
  final int upvotes;
  final int xp;

  const ContributionData({
    required this.questions,
    required this.answers,
    required this.upvotes,
    required this.xp,
  });

  factory ContributionData.fromJson(Map<String, dynamic> json) {
    return ContributionData(
      questions: json['questions'] ?? 0,
      answers: json['answers'] ?? 0,
      upvotes: json['upvotes'] ?? 0,
      xp: json['xp'] ?? 0,
    );
  }
}