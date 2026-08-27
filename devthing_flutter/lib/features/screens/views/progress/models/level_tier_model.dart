import 'package:devthing/features/screens/views/progress/widgets/developer_level_helper.dart';
import 'package:flutter/material.dart';

class LevelTierModel {
  final String key;
  final String title;
  final String iconKey;
  final String colorHex;
  final int minLevel;
  final int maxLevel;

  const LevelTierModel({
    required this.key,
    required this.title,
    required this.iconKey,
    required this.colorHex,
    required this.minLevel,
    required this.maxLevel,
  });

  Color get color => Color(int.parse(colorHex.replaceFirst('#', '0xFF')));
  IconData get icon => DeveloperLevelHelper.iconForKey(iconKey);

  factory LevelTierModel.fromJson(Map<String, dynamic> json) => LevelTierModel(
        key: json['key'] as String,
        title: json['title'] as String,
        iconKey: json['iconKey'] as String,
        colorHex: json['colorHex'] as String,
        minLevel: json['minLevel'] as int,
        maxLevel: json['maxLevel'] as int,
      );
}