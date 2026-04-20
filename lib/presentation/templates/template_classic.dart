import 'package:flutter/material.dart';
import '../../data/models/resume_model.dart';

class TemplateClassic extends StatelessWidget {
  final ResumeModel resume;

  const TemplateClassic({super.key, required this.resume});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              resume.fullName,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text("${resume.email} | ${resume.phone}"),
            const Divider(height: 30),
            _section("Summary", resume.summary),
            _section("Objective", resume.objective),
            _section("Skills", resume.skills.join(", ")),
            _section(
              "Education",
              resume.education
                  .map((e) => "${e.degree} - ${e.institution} (${e.year})")
                  .join("\n"),
            ),
            _section(
              "Projects",
              resume.projects
                  .map((p) => "${p.title}\n${p.techStack}\n${p.description}")
                  .join("\n\n"),
            ),
            _section(
              "Experience",
              resume.experiences
                  .map((e) => "${e.role} - ${e.company}\n${e.description}")
                  .join("\n\n"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _section(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(content),
        ],
      ),
    );
  }
}