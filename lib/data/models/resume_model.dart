import 'education_model.dart';
import 'experience_model.dart';
import 'project_model.dart';
import 'certification_model.dart';

class ResumeModel {
  String id;
  String fullName;
  String email;
  String phone;
  String address;
  String linkedIn;
  String github;
  String portfolio;
  String summary;
  String objective;
  List<String> skills;
  List<EducationModel> education;
  List<ExperienceModel> experiences;
  List<ProjectModel> projects;
  List<CertificationModel> certifications;
  List<String> achievements;
  List<String> languages;
  String selectedTemplate;

  ResumeModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.address,
    required this.linkedIn,
    required this.github,
    required this.portfolio,
    required this.summary,
    required this.objective,
    required this.skills,
    required this.education,
    required this.experiences,
    required this.projects,
    required this.certifications,
    required this.achievements,
    required this.languages,
    required this.selectedTemplate,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'address': address,
      'linkedIn': linkedIn,
      'github': github,
      'portfolio': portfolio,
      'summary': summary,
      'objective': objective,
      'skills': skills,
      'education': education.map((e) => e.toJson()).toList(),
      'experiences': experiences.map((e) => e.toJson()).toList(),
      'projects': projects.map((e) => e.toJson()).toList(),
      'certifications': certifications.map((e) => e.toJson()).toList(),
      'achievements': achievements,
      'languages': languages,
      'selectedTemplate': selectedTemplate,
    };
  }

  factory ResumeModel.fromJson(Map<String, dynamic> json) {
    return ResumeModel(
      id: json['id'],
      fullName: json['fullName'],
      email: json['email'],
      phone: json['phone'],
      address: json['address'],
      linkedIn: json['linkedIn'],
      github: json['github'],
      portfolio: json['portfolio'],
      summary: json['summary'],
      objective: json['objective'],
      skills: List<String>.from(json['skills']),
      education: (json['education'] as List)
          .map((e) => EducationModel.fromJson(e))
          .toList(),
      experiences: (json['experiences'] as List)
          .map((e) => ExperienceModel.fromJson(e))
          .toList(),
      projects: (json['projects'] as List)
          .map((e) => ProjectModel.fromJson(e))
          .toList(),
      certifications: (json['certifications'] as List)
          .map((e) => CertificationModel.fromJson(e))
          .toList(),
      achievements: List<String>.from(json['achievements']),
      languages: List<String>.from(json['languages']),
      selectedTemplate: json['selectedTemplate'],
    );
  }
}