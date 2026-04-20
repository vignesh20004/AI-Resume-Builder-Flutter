import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/resume_model.dart';

class LocalStorageService {
  static const String resumeKey = 'saved_resumes';

  static Future<void> saveOrUpdateResume(ResumeModel resume) async {
    final prefs = await SharedPreferences.getInstance();
    final existing = prefs.getStringList(resumeKey) ?? [];

    List<ResumeModel> resumes = existing
        .map((e) => ResumeModel.fromJson(jsonDecode(e)))
        .toList();

    final index = resumes.indexWhere((r) => r.id == resume.id);

    if (index >= 0) {
      resumes[index] = resume;
    } else {
      resumes.add(resume);
    }

    final encoded = resumes.map((e) => jsonEncode(e.toJson())).toList();
    await prefs.setStringList(resumeKey, encoded);
  }

  static Future<List<ResumeModel>> getResumes() async {
    final prefs = await SharedPreferences.getInstance();
    final existing = prefs.getStringList(resumeKey) ?? [];
    return existing
        .map((e) => ResumeModel.fromJson(jsonDecode(e)))
        .toList();
  }

  static Future<void> deleteResume(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final existing = prefs.getStringList(resumeKey) ?? [];

    List<ResumeModel> resumes = existing
        .map((e) => ResumeModel.fromJson(jsonDecode(e)))
        .toList();

    resumes.removeWhere((resume) => resume.id == id);

    final encoded = resumes.map((e) => jsonEncode(e.toJson())).toList();
    await prefs.setStringList(resumeKey, encoded);
  }
}