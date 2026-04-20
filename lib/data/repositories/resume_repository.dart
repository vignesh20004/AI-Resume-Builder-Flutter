import '../models/resume_model.dart';
import '../services/local_storage_service.dart';

class ResumeRepository {
  Future<void> saveResume(ResumeModel resume) async {
    await LocalStorageService.saveResume(resume);
  }

  Future<List<ResumeModel>> getAllResumes() async {
    return await LocalStorageService.getResumes();
  }
}