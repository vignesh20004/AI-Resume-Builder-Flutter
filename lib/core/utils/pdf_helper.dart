import '../../data/models/resume_model.dart';
import '../../data/services/pdf_service.dart';

class PdfHelper {
  static Future<void> exportResume(ResumeModel resume) async {
    await PdfService.generateAndPrintResume(resume);
  }
}