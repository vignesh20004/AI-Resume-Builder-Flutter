import 'package:flutter/material.dart';
import '../../data/models/resume_model.dart';

class TemplateFresher extends StatelessWidget {
  final ResumeModel resume;

  const TemplateFresher({super.key, required this.resume});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              resume.fullName,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text("${resume.email} | ${resume.phone}"),
            const SizedBox(height: 20),
            const Text("Career Objective",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(resume.objective),
            const SizedBox(height: 16),
            const Text("Education",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ...resume.education.map(
                  (e) => ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(e.degree),
                subtitle: Text("${e.institution} • ${e.year}"),
                trailing: Text(e.cgpa),
              ),
            ),
            const SizedBox(height: 16),
            const Text("Projects",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ...resume.projects.map(
                  (p) => Card(
                child: ListTile(
                  title: Text(p.title),
                  subtitle: Text(p.description),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}