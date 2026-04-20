import 'package:flutter/material.dart';

class ExperienceFormWidget extends StatelessWidget {
  final TextEditingController roleController;
  final TextEditingController companyController;
  final TextEditingController durationController;
  final TextEditingController descriptionController;

  const ExperienceFormWidget({
    super.key,
    required this.roleController,
    required this.companyController,
    required this.durationController,
    required this.descriptionController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          controller: roleController,
          decoration: const InputDecoration(labelText: "Role"),
        ),
        const SizedBox(height: 10),
        TextFormField(
          controller: companyController,
          decoration: const InputDecoration(labelText: "Company"),
        ),
        const SizedBox(height: 10),
        TextFormField(
          controller: durationController,
          decoration: const InputDecoration(labelText: "Duration"),
        ),
        const SizedBox(height: 10),
        TextFormField(
          controller: descriptionController,
          maxLines: 3,
          decoration: const InputDecoration(labelText: "Description"),
        ),
      ],
    );
  }
}