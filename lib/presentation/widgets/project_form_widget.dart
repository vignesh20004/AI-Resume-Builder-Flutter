import 'package:flutter/material.dart';

class ProjectFormWidget extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController techController;
  final TextEditingController descController;
  final TextEditingController githubController;

  const ProjectFormWidget({
    super.key,
    required this.titleController,
    required this.techController,
    required this.descController,
    required this.githubController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          controller: titleController,
          decoration: const InputDecoration(labelText: "Project Title"),
        ),
        const SizedBox(height: 10),
        TextFormField(
          controller: techController,
          decoration: const InputDecoration(labelText: "Tech Stack"),
        ),
        const SizedBox(height: 10),
        TextFormField(
          controller: descController,
          maxLines: 3,
          decoration: const InputDecoration(labelText: "Description"),
        ),
        const SizedBox(height: 10),
        TextFormField(
          controller: githubController,
          decoration: const InputDecoration(labelText: "GitHub Link"),
        ),
      ],
    );
  }
}