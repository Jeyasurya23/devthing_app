import 'package:devthing/features/screens/views/settings/models/policy_section_model.dart';

class TermsAndConditionsModel {
  final String title;
  final String lastUpdated;
  final List<PolicySectionModel> sections;

  const TermsAndConditionsModel({
    required this.title,
    required this.lastUpdated,
    required this.sections,
  });

  factory TermsAndConditionsModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return TermsAndConditionsModel(
      title: json['title'],
      lastUpdated: json['lastUpdated'],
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