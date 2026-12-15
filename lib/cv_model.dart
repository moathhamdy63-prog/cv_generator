class WorkExperience {
  final String jobTitle;
  final String companyName;

  WorkExperience({
    required this.jobTitle,
    required this.companyName,
  });
}

class CVModel {
  final String summary;
  final String fullName;
  final String skills;
  final String category;
  final String email;
  final String phone;
  final String location;
  final String languageName;
  final String proficiencyLevel;
  final List<WorkExperience> experiences;
  final String certificateName;
  final String issuingOrganization;
  final String linkedIn;
  final String gitHub;
  final String portfolio;

  const CVModel({
    required this.summary,
    required this.fullName,
    required this.skills,
    required this.category,
    required this.email,
    required this.phone,
    required this.location,
    required this.languageName,
    required this.proficiencyLevel,
    required this.experiences,
    required this.certificateName,
    required this.issuingOrganization,
    required this.linkedIn,
    required this.gitHub,
    required this.portfolio,
  });
}