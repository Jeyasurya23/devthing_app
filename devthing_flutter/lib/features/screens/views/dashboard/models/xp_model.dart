import 'package:devthing/features/screens/views/progress/widgets/developer_level_helper.dart';
import 'package:flutter/material.dart';

class XpModel {
  final int xp;
  final int level;
  final int requiredXpForNextLevel;
  final int currentLevelFloorXp;
  final bool maxLevel;
  final String tierKey;
  final String tierTitle;
  final String tierIconKey;
  final String tierColorHex;
  final int tierMinLevel;
  final int tierMaxLevel;
  final String? nextTierTitle;

  const XpModel({
    required this.xp,
    required this.level,
    required this.requiredXpForNextLevel,
    required this.currentLevelFloorXp,
    required this.maxLevel,
    required this.tierKey,
    required this.tierTitle,
    required this.tierIconKey,
    required this.tierColorHex,
    required this.tierMinLevel,
    required this.tierMaxLevel,
    this.nextTierTitle,
  });

  Color get tierColor => Color(int.parse(tierColorHex.replaceFirst('#', '0xFF')));
  IconData get tierIcon => DeveloperLevelHelper.iconForKey(tierIconKey);

  double get progress {
    final span = requiredXpForNextLevel - currentLevelFloorXp;
    if (span <= 0) return 1.0;
    return ((xp - currentLevelFloorXp) / span).clamp(0.0, 1.0);
  }

  factory XpModel.fromJson(Map<String, dynamic> json) => XpModel(
        xp: json['xp'] as int,
        level: json['level'] as int,
        requiredXpForNextLevel: json['requiredXpForNextLevel'] as int,
        currentLevelFloorXp: json['currentLevelFloorXp'] as int,
        maxLevel: json['maxLevel'] as bool? ?? false,
        tierKey: json['tierKey'] as String,
        tierTitle: json['tierTitle'] as String,
        tierIconKey: json['tierIconKey'] as String,
        tierColorHex: json['tierColorHex'] as String,
        tierMinLevel: json['tierMinLevel'] as int,
        tierMaxLevel: json['tierMaxLevel'] as int,
        nextTierTitle: json['nextTierTitle'] as String?,
      );
}