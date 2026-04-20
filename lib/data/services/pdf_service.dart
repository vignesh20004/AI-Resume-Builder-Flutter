import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/resume_model.dart';

class PdfService {
  static Future<void> generateAndPrintResume(ResumeModel resume) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        margin: const pw.EdgeInsets.all(28),
        build: (context) => [
          pw.Text(
            resume.fullName,
            style: pw.TextStyle(
              fontSize: 24,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.SizedBox(height: 6),
          pw.Text("${resume.email} | ${resume.phone}"),
          pw.Text("${resume.linkedIn} | ${resume.github}"),
          pw.SizedBox(height: 14),
          pw.Divider(),

          _sectionTitle("PROFESSIONAL SUMMARY"),
          pw.Text(resume.summary),
          pw.SizedBox(height: 12),

          _sectionTitle("CAREER OBJECTIVE"),
          pw.Text(resume.objective),
          pw.SizedBox(height: 12),

          _sectionTitle("SKILLS"),
          pw.Wrap(
            spacing: 8,
            runSpacing: 8,
            children: resume.skills.map((skill) {
              return pw.Container(
                padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(),
                  borderRadius: pw.BorderRadius.circular(12),
                ),
                child: pw.Text(skill),
              );
            }).toList(),
          ),
          pw.SizedBox(height: 12),

          _sectionTitle("EDUCATION"),
          ...resume.education.map(
                (edu) => pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 8),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    edu.degree,
                    style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                  ),
                  pw.Text("${edu.institution} | ${edu.year} | ${edu.cgpa}"),
                ],
              ),
            ),
          ),

          pw.SizedBox(height: 12),
          _sectionTitle("PROJECTS"),
          ...resume.projects.map(
                (project) => pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 10),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    project.title,
                    style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                  ),
                  pw.Text("Tech Stack: ${project.techStack}"),
                  pw.SizedBox(height: 4),
                  pw.Text(project.description),
                ],
              ),
            ),
          ),

          if (resume.experiences.isNotEmpty) ...[
            pw.SizedBox(height: 12),
            _sectionTitle("EXPERIENCE"),
            ...resume.experiences.map(
                  (exp) => pw.Padding(
                padding: const pw.EdgeInsets.only(bottom: 10),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      "${exp.role} - ${exp.company}",
                      style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                    ),
                    pw.Text(exp.duration),
                    pw.SizedBox(height: 4),
                    pw.Text(exp.description),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );

    await Printing.layoutPdf(onLayout: (format) async => pdf.save());
  }

  static pw.Widget _sectionTitle(String title) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          title,
          style: pw.TextStyle(
            fontSize: 14,
            fontWeight: pw.FontWeight.bold,
          ),
        ),
        pw.SizedBox(height: 4),
        pw.Divider(),
      ],
    );
  }

  static Future<File> savePdfLocally(ResumeModel resume) async {
    final pdf = pw.Document();
    pdf.addPage(
      pw.Page(
        build: (context) => pw.Center(
          child: pw.Text("Resume PDF for ${resume.fullName}"),
        ),
      ),
    );

    final dir = await getApplicationDocumentsDirectory();
    final file = File("${dir.path}/${resume.fullName}_resume.pdf");
    await file.writeAsBytes(await pdf.save());
    return file;
  }
}