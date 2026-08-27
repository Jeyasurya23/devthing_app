import 'package:devthing/features/screens/views/progress/models/achievement_model.dart';

class User {
  final int id;
  final String username;
  final String fullName;
  final String email;
  final String pendingEmail;
  final String description;
  final String subscriptionType;
  final int devAiUsed;
  final bool active;
  final bool verified;
  final int questions;
  final int answers;
  final int upvotes;
  final String memberSince;
  final List<String> techStacks;
  final List<String> pinnedBadges;
  final List<AchievementModel> achievements;
  final int level;
  final String tierTitle;

  const User({
    required this.id,
    required this.username,
    required this.fullName,
    required this.email,
    required this.pendingEmail,
    required this.description,
    required this.subscriptionType,
    required this.devAiUsed,
    required this.active,
    required this.verified,
    required this.questions,
    required this.answers,
    required this.upvotes,
    required this.memberSince,
    required this.techStacks,
    this.pinnedBadges = const [],
    this.achievements = const [], 
    required this.level, 
    required this.tierTitle,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as int,
      username: json['username'] as String,
      fullName: json['fullName'] as String,
      email: json['email'] as String,
      pendingEmail: json['pendingEmail'] ?? '',
      description: json['description'] ?? '',
      subscriptionType: json['subscriptionType'] ?? 'FREE',
      devAiUsed: json['devAiUsed'] ?? 0,
      active: json['active'] ?? false,
      verified: json['verified'] ?? false,
      questions: json['questions'] ?? 0,
      answers: json['answers'] ?? 0,
      upvotes: json['upvotes'] ?? 0,
      memberSince: json['memberSince'] ?? '',
      techStacks: List<String>.from(json['techStacks'] ?? []),
      pinnedBadges: List<String>.from(json['pinnedBadges'] ?? []),
      achievements: (json['achievements'] as List<dynamic>? ?? [])
          .map((e) => AchievementModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      level: json['level'] ?? 1,
      tierTitle: json['tierTitle'] ?? '',
    );
  }

  factory User.empty() => const User(
    id: 0,
    username: '',
    fullName: '',
    email: '',
    pendingEmail: '',
    description: '',
    subscriptionType: '',
    devAiUsed: 0,
    active: false,
    verified: false,
    questions: 0,
    answers: 0,
    upvotes: 0,
    memberSince: '',
    techStacks: [],
    pinnedBadges: [],
    achievements: [],
    level: 1,
    tierTitle: '',
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'username': username,
    'fullName': fullName,
    'email': email,
    'pendingEmail': pendingEmail,
    'description': description,
    'subscriptionType': subscriptionType,
    'devAiUsed': devAiUsed,
    'active': active,
    'verified': verified,
    'questions': questions,
    'answers': answers,
    'upvotes': upvotes,
    'memberSince': memberSince,
    'techStacks': techStacks,
    'pinnedBadges': pinnedBadges,
    'achievements': achievements.map((a) => a.toJson()).toList(),
    'level': level,
    'tierTitle': tierTitle,
  };

  User copyWith({
    int? id,
    String? username,
    String? fullName,
    String? email,
    String? pendingEmail,
    String? description,
    String? subscriptionType,
    int? devAiUsed,
    bool? active,
    bool? verified,
    int? questions,
    int? answers,
    int? upvotes,
    String? memberSince,
    List<String>? techStacks,
    List<String>? pinnedBadges,
    List<AchievementModel>? achievements,
    int? level,
    String? tierTitle,
  }) {
    return User(
      id: id ?? this.id,
      username: username ?? this.username,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      pendingEmail: pendingEmail ?? this.pendingEmail,
      description: description ?? this.description,
      subscriptionType: subscriptionType ?? this.subscriptionType,
      devAiUsed: devAiUsed ?? this.devAiUsed,
      active: active ?? this.active,
      verified: verified ?? this.verified,
      questions: questions ?? this.questions,
      answers: answers ?? this.answers,
      upvotes: upvotes ?? this.upvotes,
      memberSince: memberSince ?? this.memberSince,
      techStacks: techStacks ?? this.techStacks,
      pinnedBadges: pinnedBadges ?? this.pinnedBadges,
      achievements: achievements ?? this.achievements,
      level: level ?? this.level,
      tierTitle: tierTitle ?? this.tierTitle,
    );
  }
}