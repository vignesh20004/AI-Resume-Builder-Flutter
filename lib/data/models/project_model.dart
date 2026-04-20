class ProjectModel {
  String title;
  String techStack;
  String description;
  String githubLink;

  ProjectModel({
    required this.title,
    required this.techStack,
    required this.description,
    required this.githubLink,
  });

  Map<String, dynamic> toJson() => {
    'title': title,
    'techStack': techStack,
    'description': description,
    'githubLink': githubLink,
  };

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    return ProjectModel(
      title: json['title'],
      techStack: json['techStack'],
      description: json['description'],
      githubLink: json['githubLink'],
    );
  }
}