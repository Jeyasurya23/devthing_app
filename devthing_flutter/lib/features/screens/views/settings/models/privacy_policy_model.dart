
import 'package:devthing/features/screens/views/settings/models/policy_section_model.dart';

class PrivacyPolicyModel {
  final String title;
  final String lastUpdated;
  final String contactEmail;
  final List<PolicySectionModel> sections;

  const PrivacyPolicyModel({
    required this.title,
    required this.lastUpdated,
    required this.contactEmail,
    required this.sections,
  });

  factory PrivacyPolicyModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return PrivacyPolicyModel(
      title: json['title'],
      lastUpdated: json['lastUpdated'],
      contactEmail: json['contactEmail'],
      sections: (json['sections'] as List)
          .map(
            (e) => PolicySectionModel.fromJson(e),
          )
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'title': title,
        'lastUpdated': lastUpdated,
        'sections':
            sections.map((e) => e.toJson()).toList(),
      };
}