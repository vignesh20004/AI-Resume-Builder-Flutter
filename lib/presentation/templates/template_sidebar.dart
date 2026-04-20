import 'package:flutter/material.dart';
import '../../data/models/resume_model.dart';

class TemplateSidebar extends StatelessWidget {
  final ResumeModel resume;

  const TemplateSidebar({super.key, required this.resume});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        color: Colors.white,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 120,
              padding: const EdgeInsets.all(16),
              color: Colors.blueGrey.shade900,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Contact",
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(resume.email, style: const TextStyle(color: Colors.white)),
                  const SizedBox(height: 8),
                  Text(resume.phone, style: const TextStyle(color: Colors.white)),
                  const SizedBox(height: 16),
                  const Text("Skills",
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(
                    resume.skills.join("\n"),
                    style: const TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      resume.fullName,
                      style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 14),
                    const Text("Summary",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    Text(resume.summary),
                    const SizedBox(height: 14),
                    const Text("Projects",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    ...resume.projects.map(
                          (p) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Text("${p.title}\n${p.description}"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}