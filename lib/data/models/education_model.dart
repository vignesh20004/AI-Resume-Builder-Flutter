class EducationModel {
  String degree;
  String institution;
  String year;
  String cgpa;

  EducationModel({
    required this.degree,
    required this.institution,
    required this.year,
    required this.cgpa,
  });

  Map<String, dynamic> toJson() => {
    'degree': degree,
    'institution': institution,
    'year': year,
    'cgpa': cgpa,
  };

  factory EducationModel.fromJson(Map<String, dynamic> json) {
    return EducationModel(
      degree: json['degree'],
      institution: json['institution'],
      year: json['year'],
      cgpa: json['cgpa'],
    );
  }
}