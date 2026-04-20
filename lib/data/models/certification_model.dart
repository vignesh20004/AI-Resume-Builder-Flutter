class CertificationModel {
  String title;
  String issuer;
  String year;

  CertificationModel({
    required this.title,
    required this.issuer,
    required this.year,
  });

  Map<String, dynamic> toJson() => {
    'title': title,
    'issuer': issuer,
    'year': year,
  };

  factory CertificationModel.fromJson(Map<String, dynamic> json) {
    return CertificationModel(
      title: json['title'] ?? '',
      issuer: json['issuer'] ?? '',
      year: json['year'] ?? '',
    );
  }
}