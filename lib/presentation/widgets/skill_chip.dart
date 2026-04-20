import 'package:flutter/material.dart';

class SkillChip extends StatelessWidget {
  final String skill;
  final VoidCallback? onDeleted;

  const SkillChip({
    super.key,
    required this.skill,
    this.onDeleted,
  });

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(skill),
      deleteIcon: onDeleted != null ? const Icon(Icons.close) : null,
      onDeleted: onDeleted,
    );
  }
}