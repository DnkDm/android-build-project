enum IssuePriority {
  low,
  medium,
  high;

  String get displayName {
    switch (this) {
      case IssuePriority.low:
        return 'Low';
      case IssuePriority.medium:
        return 'Medium';
      case IssuePriority.high:
        return 'High';
    }
  }
}

enum IssueStage {
  sitePreparation,
  foundation,
  structure,
  roofAndFacade,
  engineeringSystems,
  interiorWorks;

  String get displayName {
    switch (this) {
      case IssueStage.sitePreparation:
        return 'Site Preparation';
      case IssueStage.foundation:
        return 'Foundation';
      case IssueStage.structure:
        return 'Structure';
      case IssueStage.roofAndFacade:
        return 'Roof & Facade';
      case IssueStage.engineeringSystems:
        return 'Engineering Systems';
      case IssueStage.interiorWorks:
        return 'Interior Works';
    }
  }
}

class IssueModel {
  final String id;
  final String title;
  final IssueStage stage;
  final IssuePriority priority;
  final String description;
  final String whatWentWrong;
  final String whyItHappens;
  final List<String> whyItHappensPoints;
  final String consequences;
  final List<String> consequencesPoints;
  final String howItShouldBeDone;
  final String howToFix;
  final List<String> howToFixPoints;
  final String costImpact;
  final String proTips;
  final bool isFavorite;
  final String? userNote;

  IssueModel({
    required this.id,
    required this.title,
    required this.stage,
    required this.priority,
    required this.description,
    required this.whatWentWrong,
    required this.whyItHappens,
    required this.whyItHappensPoints,
    required this.consequences,
    required this.consequencesPoints,
    required this.howItShouldBeDone,
    required this.howToFix,
    required this.howToFixPoints,
    required this.costImpact,
    required this.proTips,
    this.isFavorite = false,
    this.userNote,
  });

  IssueModel copyWith({
    String? id,
    String? title,
    IssueStage? stage,
    IssuePriority? priority,
    String? description,
    String? whatWentWrong,
    String? whyItHappens,
    List<String>? whyItHappensPoints,
    String? consequences,
    List<String>? consequencesPoints,
    String? howItShouldBeDone,
    String? howToFix,
    List<String>? howToFixPoints,
    String? costImpact,
    String? proTips,
    bool? isFavorite,
    String? userNote,
  }) {
    return IssueModel(
      id: id ?? this.id,
      title: title ?? this.title,
      stage: stage ?? this.stage,
      priority: priority ?? this.priority,
      description: description ?? this.description,
      whatWentWrong: whatWentWrong ?? this.whatWentWrong,
      whyItHappens: whyItHappens ?? this.whyItHappens,
      whyItHappensPoints: whyItHappensPoints ?? this.whyItHappensPoints,
      consequences: consequences ?? this.consequences,
      consequencesPoints: consequencesPoints ?? this.consequencesPoints,
      howItShouldBeDone: howItShouldBeDone ?? this.howItShouldBeDone,
      howToFix: howToFix ?? this.howToFix,
      howToFixPoints: howToFixPoints ?? this.howToFixPoints,
      costImpact: costImpact ?? this.costImpact,
      proTips: proTips ?? this.proTips,
      isFavorite: isFavorite ?? this.isFavorite,
      userNote: userNote ?? this.userNote,
    );
  }
}
