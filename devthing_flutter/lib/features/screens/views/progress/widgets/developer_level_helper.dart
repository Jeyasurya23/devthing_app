import 'package:flutter/material.dart';

class DeveloperLevelHelper {
  static IconData iconForKey(String key) {
    switch (key) {
      case 'eco':
        return Icons.eco_rounded;
      case 'explore':
        return Icons.explore_rounded;
      case 'code':
        return Icons.code_rounded;
      case 'rocket':
        return Icons.rocket_launch_rounded;
      case 'stars':
        return Icons.stars_rounded;
      case 'local_fire':
        return Icons.local_fire_department_rounded;
      case 'diamond':
        return Icons.diamond_rounded;
      case 'trophy':
        return Icons.emoji_events_rounded;
      case 'military_tech':
        return Icons.military_tech_rounded;
      case 'auto_awesome':
        return Icons.auto_awesome_rounded;
      case 'bolt':
        return Icons.bolt_rounded;
      default:
        return Icons.workspace_premium_rounded;
    }
  }

  DeveloperLevelHelper._();
}