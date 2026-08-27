import 'package:flutter/material.dart';

class AchievementModel {
  final String code;
  final String title;
  final String description;
  final String category;
  final int progress;
  final int target;
  final bool unlocked;
  final int rewardXp;
  final String? unlockedAt;

  const AchievementModel({
    required this.code,
    required this.title,
    required this.description,
    required this.category,
    required this.progress,
    required this.target,
    required this.unlocked,
    required this.rewardXp,
    this.unlockedAt,
  });

  double get progressPercent => (progress / target).clamp(0.0, 1.0);
  int get remaining => (target - progress).clamp(0, target);

  IconData get icon => AchievementVisuals.iconFor(code);
  Color get color => AchievementVisuals.colorFor(code);

  factory AchievementModel.fromJson(Map<String, dynamic> json) {
    return AchievementModel(
      code: json['code'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      progress: json['progress'] ?? 0,
      target: json['target'] ?? 1,
      unlocked: json['unlocked'] ?? false,
      rewardXp: json['rewardXp'] ?? 0,
      unlockedAt: json['unlockedAt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'title': title,
      'description': description,
      'category': category,
      'progress': progress,
      'target': target,
      'unlocked': unlocked,
      'rewardXp': rewardXp,
      'unlockedAt': unlockedAt,
    };
  }
}

class AchievementVisuals {
  static IconData iconFor(String code) {
    switch (code) {
      case 'FIRST_QUESTION': return Icons.help_outline_rounded;
      case 'CURIOUS_MIND': return Icons.psychology_rounded;
      case 'DEEP_THINKER': return Icons.lightbulb_outline_rounded;
      case 'QUESTION_MASTER': return Icons.forum_rounded;
      case 'KNOWLEDGE_SEEKER': return Icons.search_rounded;
      case 'FIRST_ANSWER': return Icons.chat_bubble_outline_rounded;
      case 'PROBLEM_SOLVER': return Icons.build_outlined;
      case 'HELPFUL_DEVELOPER': return Icons.handshake_outlined;
      case 'GO_TO_EXPERT': return Icons.verified_outlined;
      case 'COMMUNITY_PILLAR': return Icons.groups_rounded;
      case 'MENTOR': return Icons.school_outlined;
      case 'FIRST_UPVOTE': return Icons.thumb_up_alt_outlined;
      case 'RISING_STAR': return Icons.star_outline_rounded;
      case 'CROWD_FAVOURITE': return Icons.favorite_outline_rounded;
      case 'POPULAR_ANSWER': return Icons.trending_up_rounded;
      case 'COMMUNITY_VOICE': return Icons.record_voice_over_outlined;
      case 'LEGEND': return Icons.emoji_events_rounded;
      case 'HALL_OF_FAME': return Icons.workspace_premium_rounded;
      case 'AI_CURIOUS': return Icons.auto_awesome_outlined;
      case 'AI_EXPLORER': return Icons.auto_awesome_rounded;
      case 'AI_ENTHUSIAST': return Icons.smart_toy_outlined;
      case 'AI_POWER_USER': return Icons.rocket_launch_rounded;
      case 'AI_NATIVE': return Icons.memory_rounded;
      case 'ALL_ROUNDER': return Icons.balance_rounded;
      case 'FULL_STACK_CONTRIBUTOR': return Icons.layers_rounded;
      case 'DEVTHING_OG': return Icons.verified_rounded;
      default: return Icons.emoji_events_outlined;
    }
  }

  static Color colorFor(String code) {
    switch (code) {
      case 'FIRST_QUESTION': return Colors.blue;
      case 'CURIOUS_MIND': return Colors.indigo;
      case 'DEEP_THINKER': return Colors.blueAccent;
      case 'QUESTION_MASTER': return Colors.purple;
      case 'KNOWLEDGE_SEEKER': return Colors.deepPurple;
      case 'FIRST_ANSWER': return Colors.green;
      case 'PROBLEM_SOLVER': return Colors.lightGreen;
      case 'HELPFUL_DEVELOPER': return Colors.teal;
      case 'GO_TO_EXPERT': return Colors.cyan;
      case 'COMMUNITY_PILLAR': return Colors.teal;
      case 'MENTOR': return Colors.green;
      case 'FIRST_UPVOTE': return Colors.orange;
      case 'RISING_STAR': return Colors.orange;
      case 'CROWD_FAVOURITE': return Colors.deepOrange;
      case 'POPULAR_ANSWER': return Colors.amber;
      case 'COMMUNITY_VOICE': return Colors.amber;
      case 'LEGEND': return Colors.red;
      case 'HALL_OF_FAME': return Colors.red;
      case 'AI_CURIOUS': return Colors.deepPurple;
      case 'AI_EXPLORER': return Colors.deepPurple;
      case 'AI_ENTHUSIAST': return Colors.purple;
      case 'AI_POWER_USER': return Colors.pink;
      case 'AI_NATIVE': return Colors.pinkAccent;
      case 'ALL_ROUNDER': return Colors.teal;
      case 'FULL_STACK_CONTRIBUTOR': return Colors.blueGrey;
      case 'DEVTHING_OG': return Colors.amber;
      default: return Colors.grey;
    }
  }
}