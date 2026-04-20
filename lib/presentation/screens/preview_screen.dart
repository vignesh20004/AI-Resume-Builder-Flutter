import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/services/pdf_service.dart';
import '../../providers/resume_provider.dart';
import '../templates/template_classic.dart';
import '../templates/template_fresher.dart';
import '../templates/template_modern.dart';
import '../templates/template_sidebar.dart';

class PreviewScreen extends StatelessWidget {
  const PreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ResumeProvider>();
    final resume = provider.resume;

    if (resume == null) {
      return const Scaffold(
        body: Center(child: Text("No resume data found")),
      );
    }

    final atsScore = provider.calculateAtsScore();

    Widget previewWidget;
    switch (resume.selectedTemplate) {
      case "modern":
        previewWidget = TemplateModern(resume: resume);
        break;
      case "sidebar":
        previewWidget = TemplateSidebar(resume: resume);
        break;
      case "fresher":
        previewWidget = TemplateFresher(resume: resume);
        break;
      default:
        previewWidget = TemplateClassic(resume: resume);
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Resume Preview")),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF0F172A), Color(0xFF1D4ED8)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "ATS Score",
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 8),
                Text(
                  "$atsScore/100",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: atsScore / 100,
                  minHeight: 10,
                  borderRadius: BorderRadius.circular(20),
                ),
              ],
            ),
          ),
          Expanded(
            child: InteractiveViewer(
              minScale: 0.8,
              maxScale: 2.2,
              child: previewWidget,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      await provider.saveResume();
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Resume saved successfully")),
                        );
                      }
                    },
                    child: const Text("Save"),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      await PdfService.generateAndPrintResume(resume);
                    },
                    child: const Text("Export PDF"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}