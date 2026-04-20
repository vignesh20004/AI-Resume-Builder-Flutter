import 'package:flutter/material.dart';
import '../data/models/certification_model.dart';
import '../data/models/education_model.dart';
import '../data/models/experience_model.dart';
import '../data/models/project_model.dart';
import '../data/models/resume_model.dart';
import '../data/services/ai_service.dart';
import '../data/services/local_storage_service.dart';

class ResumeProvider extends ChangeNotifier {
  ResumeModel? _resume;
  bool _isLoading = false;

  ResumeModel? get resume => _resume;
  bool get isLoading => _isLoading;

  void setResume(ResumeModel resume) {
    _resume = resume;
    notifyListeners();
  }

  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void addProject(ProjectModel project) {
    _resume?.projects.add(project);
    notifyListeners();
  }

  void removeProject(int index) {
    if (_resume != null && index >= 0 && index < _resume!.projects.length) {
      _resume!.projects.removeAt(index);
      notifyListeners();
    }
  }

  void addEducation(EducationModel education) {
    _resume?.education.add(education);
    notifyListeners();
  }

  void removeEducation(int index) {
    if (_resume != null && index >= 0 && index < _resume!.education.length) {
      _resume!.education.removeAt(index);
      notifyListeners();
    }
  }

  void addExperience(ExperienceModel experience) {
    _resume?.experiences.add(experience);
    notifyListeners();
  }

  void removeExperience(int index) {
    if (_resume != null && index >= 0 && index < _resume!.experiences.length) {
      _resume!.experiences.removeAt(index);
      notifyListeners();
    }
  }

  Future<void> generateSummary() async {
    if (_resume == null) return;
    setLoading(true);
    final result = await AIService.generateSummary(
      skills: _resume!.skills,
      projects: _resume!.projects.map((e) => e.title).toList(),
      experiences: _resume!.experiences.map((e) => e.role).toList(),
    );
    _resume!.summary = result;
    setLoading(false);
    notifyListeners();
  }

  Future<void> generateObjective() async {
    if (_resume == null) return;
    setLoading(true);
    final result = await AIService.generateObjective(
      skills: _resume!.skills,
      projects: _resume!.projects.map((e) => e.title).toList(),
    );
    _resume!.objective = result;
    setLoading(false);
    notifyListeners();
  }

  Future<void> improveProjectDescription(int index) async {
    if (_resume == null || index >= _resume!.projects.length) return;
    setLoading(true);
    final improved = await AIService.improveProjectDescription(
      _resume!.projects[index].description,
    );
    _resume!.projects[index].description = improved;
    setLoading(false);
    notifyListeners();
  }

  Future<void> saveResume() async {
    if (_resume != null) {
      await LocalStorageService.saveOrUpdateResume(_resume!);
    }
  }

  int calculateAtsScore() {
    if (_resume == null) return 0;
    int score = 40;

    if (_resume!.summary.trim().length > 80) score += 10;
    if (_resume!.objective.trim().length > 40) score += 10;
    if (_resume!.skills.length >= 5) score += 10;
    if (_resume!.projects.length >= 2) score += 10;
    if (_resume!.experiences.isNotEmpty) score += 10;
    if (_resume!.education.isNotEmpty) score += 5;
    if (_resume!.certifications.isNotEmpty) score += 5;

    if (score > 100) score = 100;
    return score;
  }
}