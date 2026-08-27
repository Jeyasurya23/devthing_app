class TechStackModel {
  final String name;
  final int contributions;

  const TechStackModel({
    required this.name,
    required this.contributions,
  });

  factory TechStackModel.fromJson(Map<String, dynamic> json) {
    return TechStackModel(
      name: json['name'] ?? '',
      contributions: json['contributions'] ?? 0,
    );
  }
}