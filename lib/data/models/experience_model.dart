class ExperienceModel {
  String role;
  String company;
  String duration;
  String description;

  ExperienceModel({
    required this.role,
    required this.company,
    required this.duration,
    required this.description,
  });

  Map<String, dynamic> toJson() => {
    'role': role,
    'company': company,
    'duration': duration,
    'description': description,
  };

  factory ExperienceModel.fromJson(Map<String, dynamic> json) {
    return ExperienceModel(
      role: json['role'],
      company: json['company'],
      duration: json['duration'],
      description: json['description'],
    );
  }
}