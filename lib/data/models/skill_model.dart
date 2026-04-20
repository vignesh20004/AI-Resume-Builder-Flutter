class SkillModel {
  String name;

  SkillModel({required this.name});

  Map<String, dynamic> toJson() => {
    'name': name,
  };

  factory SkillModel.fromJson(Map<String, dynamic> json) {
    return SkillModel(name: json['name'] ?? '');
  }
}