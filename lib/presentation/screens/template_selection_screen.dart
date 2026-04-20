import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/resume_provider.dart';
import '../widgets/template_card.dart';
import 'preview_screen.dart';

class TemplateSelectionScreen extends StatefulWidget {
  const TemplateSelectionScreen({super.key});

  @override
  State<TemplateSelectionScreen> createState() => _TemplateSelectionScreenState();
}

class _TemplateSelectionScreenState extends State<TemplateSelectionScreen> {
  String selected = "classic";

  @override
  Widget build(BuildContext context) {
    final provider = context.read<ResumeProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("Choose Template")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: [
            TemplateCard(
              title: "Classic",
              imagePath: "assets/images/template1.png",
              isSelected: selected == "classic",
              onTap: () => setState(() => selected = "classic"),
            ),
            TemplateCard(
              title: "Modern",
              imagePath: "assets/images/template2.png",
              isSelected: selected == "modern",
              onTap: () => setState(() => selected = "modern"),
            ),
            TemplateCard(
              title: "Sidebar",
              imagePath: "assets/images/template3.png",
              isSelected: selected == "sidebar",
              onTap: () => setState(() => selected = "sidebar"),
            ),
            TemplateCard(
              title: "Fresher",
              imagePath: "assets/images/template1.png",
              isSelected: selected == "fresher",
              onTap: () => setState(() => selected = "fresher"),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: () {
            provider.resume?.selectedTemplate = selected;
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PreviewScreen()),
            );
          },
          child: const Text("Continue"),
        ),
      ),
    );
  }
}