class XpResultModel {
  final int xp;
  final int level;
  final bool leveledUp;
  final int xpGained;
  final int requiredXpForNextLevel;
  final List<String> newlyUnlockedAchievements;

  const XpResultModel({
    required this.xp,
    required this.level,
    required this.leveledUp,
    required this.xpGained,
    required this.requiredXpForNextLevel,
    required this.newlyUnlockedAchievements,
  });

  factory XpResultModel.fromJson(Map<String, dynamic> json) {
    return XpResultModel(
      xp: json['xp'] ?? 0,
      level: json['level'] ?? 1,
      leveledUp: json['leveledUp'] ?? false,
      xpGained: json['xpGained'] ?? 0,
      requiredXpForNextLevel: json['requiredXpForNextLevel'] ?? 100,
      newlyUnlockedAchievements: (json['newlyUnlockedAchievements'] as List?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
    );
  }
}