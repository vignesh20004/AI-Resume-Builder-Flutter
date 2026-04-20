import 'package:flutter/material.dart';
import '../../data/models/resume_model.dart';

class TemplateModern extends StatelessWidget {
  final ResumeModel resume;

  const TemplateModern({super.key, required this.resume});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Card(
        margin: const EdgeInsets.all(12),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                resume.fullName,
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 6),
              Text(resume.email),
              Text(resume.phone),
              Text(resume.linkedIn),
              const SizedBox(height: 20),
              _tile("Professional Summary", resume.summary),
              _tile("Skills", resume.skills.join(" • ")),
              _tile(
                "Projects",
                resume.projects.map((p) => "${p.title} - ${p.description}").join("\n\n"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tile(String title, String content) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 6),
          Text(content),
        ],
      ),
    );
  }
}