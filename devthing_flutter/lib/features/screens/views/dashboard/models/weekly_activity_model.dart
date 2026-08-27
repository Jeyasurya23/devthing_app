class WeeklyActivity {
  final String date;
  final String day;
  final int questions;
  final int answers;
  final int upvotes;

  const WeeklyActivity({
    required this.date,
    required this.day,
    required this.questions,
    required this.answers,
    required this.upvotes,
  });

  factory WeeklyActivity.fromJson(Map<String, dynamic> json) {
    return WeeklyActivity(
      date: json['date'] ?? '',
      day: json['day'] ?? '',
      questions: json['questions'] ?? 0,
      answers: json['answers'] ?? 0,
      upvotes: json['upvotes'] ?? 0,
    );
  }
}