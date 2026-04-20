import 'package:flutter/material.dart';

class EducationFormWidget extends StatelessWidget {
  final TextEditingController degreeController;
  final TextEditingController institutionController;
  final TextEditingController yearController;
  final TextEditingController cgpaController;

  const EducationFormWidget({
    super.key,
    required this.degreeController,
    required this.institutionController,
    required this.yearController,
    required this.cgpaController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          controller: degreeController,
          decoration: const InputDecoration(labelText: "Degree"),
        ),
        const SizedBox(height: 10),
        TextFormField(
          controller: institutionController,
          decoration: const InputDecoration(labelText: "Institution"),
        ),
        const SizedBox(height: 10),
        TextFormField(
          controller: yearController,
          decoration: const InputDecoration(labelText: "Year"),
        ),
        const SizedBox(height: 10),
        TextFormField(
          controller: cgpaController,
          decoration: const InputDecoration(labelText: "CGPA / Percentage"),
        ),
      ],
    );
  }
}