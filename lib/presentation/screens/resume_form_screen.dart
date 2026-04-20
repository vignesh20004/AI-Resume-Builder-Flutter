import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/utils/helpers.dart';
import '../../core/utils/validators.dart';
import '../../data/models/certification_model.dart';
import '../../data/models/education_model.dart';
import '../../data/models/experience_model.dart';
import '../../data/models/project_model.dart';
import '../../data/models/resume_model.dart';
import '../../providers/resume_provider.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/section_card.dart';
import 'template_selection_screen.dart';

class ResumeFormScreen extends StatefulWidget {
  const ResumeFormScreen({super.key});

  @override
  State<ResumeFormScreen> createState() => _ResumeFormScreenState();
}

class _ResumeFormScreenState extends State<ResumeFormScreen> {
  final _formKey = GlobalKey<FormState>();

  // Personal
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController linkedInController = TextEditingController();
  final TextEditingController githubController = TextEditingController();
  final TextEditingController portfolioController = TextEditingController();

  // AI sections
  final TextEditingController summaryController = TextEditingController();
  final TextEditingController objectiveController = TextEditingController();

  // Skills / extras
  final TextEditingController skillInputController = TextEditingController();
  final TextEditingController achievementInputController = TextEditingController();
  final TextEditingController languageInputController = TextEditingController();

  final List<String> skills = [];
  final List<String> achievements = [];
  final List<String> languages = [];

  // Dynamic lists
  final List<EducationFormData> educationForms = [EducationFormData()];
  final List<ProjectFormData> projectForms = [ProjectFormData()];
  final List<ExperienceFormData> experienceForms = [ExperienceFormData()];
  final List<CertificationFormData> certificationForms = [CertificationFormData()];

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    linkedInController.dispose();
    githubController.dispose();
    portfolioController.dispose();
    summaryController.dispose();
    objectiveController.dispose();
    skillInputController.dispose();
    achievementInputController.dispose();
    languageInputController.dispose();

    for (final item in educationForms) {
      item.dispose();
    }
    for (final item in projectForms) {
      item.dispose();
    }
    for (final item in experienceForms) {
      item.dispose();
    }
    for (final item in certificationForms) {
      item.dispose();
    }

    super.dispose();
  }

  void _addSkill() {
    final value = skillInputController.text.trim();
    if (value.isEmpty) return;
    if (!skills.contains(value)) {
      setState(() => skills.add(value));
    }
    skillInputController.clear();
  }

  void _addAchievement() {
    final value = achievementInputController.text.trim();
    if (value.isEmpty) return;
    setState(() => achievements.add(value));
    achievementInputController.clear();
  }

  void _addLanguage() {
    final value = languageInputController.text.trim();
    if (value.isEmpty) return;
    setState(() => languages.add(value));
    languageInputController.clear();
  }

  ResumeModel _buildResumeModel({String? existingId, String? selectedTemplate}) {
    final education = educationForms
        .where((e) =>
    e.degreeController.text.trim().isNotEmpty ||
        e.institutionController.text.trim().isNotEmpty ||
        e.yearController.text.trim().isNotEmpty ||
        e.cgpaController.text.trim().isNotEmpty)
        .map(
          (e) => EducationModel(
        degree: e.degreeController.text.trim(),
        institution: e.institutionController.text.trim(),
        year: e.yearController.text.trim(),
        cgpa: e.cgpaController.text.trim(),
      ),
    )
        .toList();

    final projects = projectForms
        .where((p) =>
    p.titleController.text.trim().isNotEmpty ||
        p.techController.text.trim().isNotEmpty ||
        p.descController.text.trim().isNotEmpty ||
        p.githubController.text.trim().isNotEmpty)
        .map(
          (p) => ProjectModel(
        title: p.titleController.text.trim(),
        techStack: p.techController.text.trim(),
        description: p.descController.text.trim(),
        githubLink: p.githubController.text.trim(),
      ),
    )
        .toList();

    final experiences = experienceForms
        .where((e) =>
    e.roleController.text.trim().isNotEmpty ||
        e.companyController.text.trim().isNotEmpty ||
        e.durationController.text.trim().isNotEmpty ||
        e.descriptionController.text.trim().isNotEmpty)
        .map(
          (e) => ExperienceModel(
        role: e.roleController.text.trim(),
        company: e.companyController.text.trim(),
        duration: e.durationController.text.trim(),
        description: e.descriptionController.text.trim(),
      ),
    )
        .toList();

    final certifications = certificationForms
        .where((c) =>
    c.titleController.text.trim().isNotEmpty ||
        c.issuerController.text.trim().isNotEmpty ||
        c.yearController.text.trim().isNotEmpty)
        .map(
          (c) => CertificationModel(
        title: c.titleController.text.trim(),
        issuer: c.issuerController.text.trim(),
        year: c.yearController.text.trim(),
      ),
    )
        .toList();

    return ResumeModel(
      id: existingId ?? Helpers.generateId(),
      fullName: fullNameController.text.trim(),
      email: emailController.text.trim(),
      phone: phoneController.text.trim(),
      address: addressController.text.trim(),
      linkedIn: linkedInController.text.trim(),
      github: githubController.text.trim(),
      portfolio: portfolioController.text.trim(),
      summary: summaryController.text.trim(),
      objective: objectiveController.text.trim(),
      skills: List<String>.from(skills),
      education: education,
      experiences: experiences,
      projects: projects,
      certifications: certifications,
      achievements: List<String>.from(achievements),
      languages: List<String>.from(languages),
      selectedTemplate: selectedTemplate ?? "classic",
    );
  }

  Future<void> _generateSummary() async {
    if (skills.isEmpty && projectForms.every((p) => p.titleController.text.trim().isEmpty)) {
      Helpers.showSnackBar(
        context,
        "Add at least some skills or project details before generating summary.",
      );
      return;
    }

    final provider = context.read<ResumeProvider>();
    final current = provider.resume;

    provider.setResume(
      _buildResumeModel(
        existingId: current?.id,
        selectedTemplate: current?.selectedTemplate,
      ),
    );

    try {
      await provider.generateSummary();
      summaryController.text = provider.resume?.summary ?? "";
      Helpers.showSnackBar(context, "AI summary generated");
    } catch (e) {
      Helpers.showSnackBar(context, "Failed to generate summary");
    }
  }

  Future<void> _generateObjective() async {
    if (skills.isEmpty) {
      Helpers.showSnackBar(context, "Add some skills before generating objective.");
      return;
    }

    final provider = context.read<ResumeProvider>();
    final current = provider.resume;

    provider.setResume(
      _buildResumeModel(
        existingId: current?.id,
        selectedTemplate: current?.selectedTemplate,
      ),
    );

    try {
      await provider.generateObjective();
      objectiveController.text = provider.resume?.objective ?? "";
      Helpers.showSnackBar(context, "AI objective generated");
    } catch (e) {
      Helpers.showSnackBar(context, "Failed to generate objective");
    }
  }

  Future<void> _improveProjectDescription(int index) async {
    final provider = context.read<ResumeProvider>();

    final current = provider.resume;
    provider.setResume(
      _buildResumeModel(
        existingId: current?.id,
        selectedTemplate: current?.selectedTemplate,
      ),
    );

    if (index >= projectForms.length ||
        projectForms[index].descController.text.trim().isEmpty) {
      Helpers.showSnackBar(context, "Enter project description first.");
      return;
    }

    try {
      await provider.improveProjectDescription(index);
      final updated = provider.resume;
      if (updated != null && index < updated.projects.length) {
        projectForms[index].descController.text = updated.projects[index].description;
      }
      Helpers.showSnackBar(context, "Project description improved");
    } catch (e) {
      Helpers.showSnackBar(context, "Failed to improve project description");
    }
  }

  void _continueToTemplates() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    _addPendingInputsSilently();

    final provider = context.read<ResumeProvider>();
    final existing = provider.resume;

    final resume = _buildResumeModel(
      existingId: existing?.id,
      selectedTemplate: existing?.selectedTemplate,
    );

    provider.setResume(resume);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const TemplateSelectionScreen(),
      ),
    );
  }

  void _addPendingInputsSilently() {
    final skill = skillInputController.text.trim();
    if (skill.isNotEmpty && !skills.contains(skill)) {
      skills.add(skill);
      skillInputController.clear();
    }

    final achievement = achievementInputController.text.trim();
    if (achievement.isNotEmpty) {
      achievements.add(achievement);
      achievementInputController.clear();
    }

    final language = languageInputController.text.trim();
    if (language.isNotEmpty) {
      languages.add(language);
      languageInputController.clear();
    }

    setState(() {});
  }

  Widget _buildChipList(
      List<String> items, {
        required Color backgroundColor,
        required void Function(int index) onRemove,
      }) {
    if (items.isEmpty) {
      return const Text(
        "Nothing added yet",
        style: TextStyle(color: Colors.black54),
      );
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: List.generate(
        items.length,
            (index) => Chip(
          label: Text(items[index]),
          backgroundColor: backgroundColor,
          deleteIcon: const Icon(Icons.close),
          onDeleted: () => onRemove(index),
        ),
      ),
    );
  }

  Widget _buildAddRow({
    required TextEditingController controller,
    required String hint,
    required VoidCallback onAdd,
  }) {
    return Row(
      children: [
        Expanded(
          child: TextFormField(
            controller: controller,
            decoration: InputDecoration(
              labelText: hint,
            ),
            onFieldSubmitted: (_) => onAdd(),
          ),
        ),
        const SizedBox(width: 10),
        SizedBox(
          height: 52,
          child: ElevatedButton.icon(
            onPressed: onAdd,
            icon: const Icon(Icons.add),
            label: const Text("Add"),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader({
    required String title,
    required String buttonText,
    required VoidCallback onPressed,
    IconData icon = Icons.add_circle_outline,
  }) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        TextButton.icon(
          onPressed: onPressed,
          icon: Icon(icon),
          label: Text(buttonText),
        ),
      ],
    );
  }

  Widget _buildPremiumTopBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0F172A), Color(0xFF1D4ED8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Create Premium Resume",
            style: TextStyle(
              color: Colors.white,
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            "Add your details, generate AI content, choose templates, and export professional resumes.",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ResumeProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: SafeArea(
        child: Column(
          children: [
            _buildPremiumTopBanner(),
            Expanded(
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      SectionCard(
                        title: "Personal Details",
                        child: Column(
                          children: [
                            CustomTextField(
                              controller: fullNameController,
                              label: "Full Name",
                              validator: (v) => Validators.requiredField(v, fieldName: "Full Name"),
                            ),
                            const SizedBox(height: 12),
                            CustomTextField(
                              controller: emailController,
                              label: "Email",
                              keyboardType: TextInputType.emailAddress,
                              validator: Validators.email,
                            ),
                            const SizedBox(height: 12),
                            CustomTextField(
                              controller: phoneController,
                              label: "Phone",
                              keyboardType: TextInputType.phone,
                              validator: Validators.phone,
                            ),
                            const SizedBox(height: 12),
                            CustomTextField(
                              controller: addressController,
                              label: "Address",
                            ),
                            const SizedBox(height: 12),
                            CustomTextField(
                              controller: linkedInController,
                              label: "LinkedIn",
                            ),
                            const SizedBox(height: 12),
                            CustomTextField(
                              controller: githubController,
                              label: "GitHub",
                            ),
                            const SizedBox(height: 12),
                            CustomTextField(
                              controller: portfolioController,
                              label: "Portfolio",
                            ),
                          ],
                        ),
                      ),

                      SectionCard(
                        title: "AI Summary & Objective",
                        child: Column(
                          children: [
                            CustomTextField(
                              controller: summaryController,
                              label: "Professional Summary",
                              maxLines: 4,
                            ),
                            const SizedBox(height: 12),
                            CustomTextField(
                              controller: objectiveController,
                              label: "Career Objective",
                              maxLines: 4,
                            ),
                            const SizedBox(height: 14),
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: provider.isLoading ? null : _generateSummary,
                                    icon: const Icon(Icons.auto_awesome),
                                    label: const Text("AI Summary"),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: provider.isLoading ? null : _generateObjective,
                                    icon: const Icon(Icons.psychology_alt_outlined),
                                    label: const Text("AI Objective"),
                                  ),
                                ),
                              ],
                            ),
                            if (provider.isLoading) ...[
                              const SizedBox(height: 14),
                              const LinearProgressIndicator(),
                            ],
                          ],
                        ),
                      ),

                      SectionCard(
                        title: "Skills",
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildAddRow(
                              controller: skillInputController,
                              hint: "Enter a skill",
                              onAdd: _addSkill,
                            ),
                            const SizedBox(height: 14),
                            _buildChipList(
                              skills,
                              backgroundColor: const Color(0xFFDBEAFE),
                              onRemove: (index) {
                                setState(() => skills.removeAt(index));
                              },
                            ),
                          ],
                        ),
                      ),

                      SectionCard(
                        title: "Achievements",
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildAddRow(
                              controller: achievementInputController,
                              hint: "Enter an achievement",
                              onAdd: _addAchievement,
                            ),
                            const SizedBox(height: 14),
                            _buildChipList(
                              achievements,
                              backgroundColor: const Color(0xFFEDE9FE),
                              onRemove: (index) {
                                setState(() => achievements.removeAt(index));
                              },
                            ),
                          ],
                        ),
                      ),

                      SectionCard(
                        title: "Languages",
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildAddRow(
                              controller: languageInputController,
                              hint: "Enter a language",
                              onAdd: _addLanguage,
                            ),
                            const SizedBox(height: 14),
                            _buildChipList(
                              languages,
                              backgroundColor: const Color(0xFFD1FAE5),
                              onRemove: (index) {
                                setState(() => languages.removeAt(index));
                              },
                            ),
                          ],
                        ),
                      ),

                      SectionCard(
                        title: "Education",
                        child: Column(
                          children: [
                            _buildSectionHeader(
                              title: "Academic Details",
                              buttonText: "Add Education",
                              onPressed: () {
                                setState(() {
                                  educationForms.add(EducationFormData());
                                });
                              },
                            ),
                            const SizedBox(height: 8),
                            ...List.generate(
                              educationForms.length,
                                  (index) => _buildEducationCard(index),
                            ),
                          ],
                        ),
                      ),

                      SectionCard(
                        title: "Projects",
                        child: Column(
                          children: [
                            _buildSectionHeader(
                              title: "Project Details",
                              buttonText: "Add Project",
                              onPressed: () {
                                setState(() {
                                  projectForms.add(ProjectFormData());
                                });
                              },
                            ),
                            const SizedBox(height: 8),
                            ...List.generate(
                              projectForms.length,
                                  (index) => _buildProjectCard(index, provider.isLoading),
                            ),
                          ],
                        ),
                      ),

                      SectionCard(
                        title: "Experience",
                        child: Column(
                          children: [
                            _buildSectionHeader(
                              title: "Internship / Work Experience",
                              buttonText: "Add Experience",
                              onPressed: () {
                                setState(() {
                                  experienceForms.add(ExperienceFormData());
                                });
                              },
                            ),
                            const SizedBox(height: 8),
                            ...List.generate(
                              experienceForms.length,
                                  (index) => _buildExperienceCard(index),
                            ),
                          ],
                        ),
                      ),

                      SectionCard(
                        title: "Certifications",
                        child: Column(
                          children: [
                            _buildSectionHeader(
                              title: "Certification Details",
                              buttonText: "Add Certification",
                              onPressed: () {
                                setState(() {
                                  certificationForms.add(CertificationFormData());
                                });
                              },
                            ),
                            const SizedBox(height: 8),
                            ...List.generate(
                              certificationForms.length,
                                  (index) => _buildCertificationCard(index),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 8),

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(22),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 16,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            const Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                "Next Step",
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                "Continue to choose your resume template and preview your final resume.",
                                style: TextStyle(
                                  color: Colors.black54,
                                  height: 1.4,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              width: double.infinity,
                              height: 54,
                              child: ElevatedButton.icon(
                                onPressed: _continueToTemplates,
                                icon: const Icon(Icons.arrow_forward_rounded),
                                label: const Text("Continue to Templates"),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEducationCard(int index) {
    final item = educationForms[index];

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                "Education ${index + 1}",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              if (educationForms.length > 1)
                IconButton(
                  onPressed: () {
                    setState(() {
                      educationForms[index].dispose();
                      educationForms.removeAt(index);
                    });
                  },
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                ),
            ],
          ),
          const SizedBox(height: 8),
          CustomTextField(
            controller: item.degreeController,
            label: "Degree",
          ),
          const SizedBox(height: 10),
          CustomTextField(
            controller: item.institutionController,
            label: "Institution",
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: CustomTextField(
                  controller: item.yearController,
                  label: "Year",
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: CustomTextField(
                  controller: item.cgpaController,
                  label: "CGPA / Percentage",
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProjectCard(int index, bool isLoading) {
    final item = projectForms[index];

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                "Project ${index + 1}",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              if (projectForms.length > 1)
                IconButton(
                  onPressed: () {
                    setState(() {
                      projectForms[index].dispose();
                      projectForms.removeAt(index);
                    });
                  },
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                ),
            ],
          ),
          const SizedBox(height: 8),
          CustomTextField(
            controller: item.titleController,
            label: "Project Title",
          ),
          const SizedBox(height: 10),
          CustomTextField(
            controller: item.techController,
            label: "Tech Stack",
          ),
          const SizedBox(height: 10),
          CustomTextField(
            controller: item.descController,
            label: "Project Description",
            maxLines: 4,
          ),
          const SizedBox(height: 10),
          CustomTextField(
            controller: item.githubController,
            label: "GitHub Link",
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton.icon(
              onPressed: isLoading ? null : () => _improveProjectDescription(index),
              icon: const Icon(Icons.auto_fix_high),
              label: const Text("Improve with AI"),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExperienceCard(int index) {
    final item = experienceForms[index];

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                "Experience ${index + 1}",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              if (experienceForms.length > 1)
                IconButton(
                  onPressed: () {
                    setState(() {
                      experienceForms[index].dispose();
                      experienceForms.removeAt(index);
                    });
                  },
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                ),
            ],
          ),
          const SizedBox(height: 8),
          CustomTextField(
            controller: item.roleController,
            label: "Role",
          ),
          const SizedBox(height: 10),
          CustomTextField(
            controller: item.companyController,
            label: "Company",
          ),
          const SizedBox(height: 10),
          CustomTextField(
            controller: item.durationController,
            label: "Duration",
          ),
          const SizedBox(height: 10),
          CustomTextField(
            controller: item.descriptionController,
            label: "Description",
            maxLines: 4,
          ),
        ],
      ),
    );
  }

  Widget _buildCertificationCard(int index) {
    final item = certificationForms[index];

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                "Certification ${index + 1}",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              if (certificationForms.length > 1)
                IconButton(
                  onPressed: () {
                    setState(() {
                      certificationForms[index].dispose();
                      certificationForms.removeAt(index);
                    });
                  },
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                ),
            ],
          ),
          const SizedBox(height: 8),
          CustomTextField(
            controller: item.titleController,
            label: "Certification Title",
          ),
          const SizedBox(height: 10),
          CustomTextField(
            controller: item.issuerController,
            label: "Issuer",
          ),
          const SizedBox(height: 10),
          CustomTextField(
            controller: item.yearController,
            label: "Year",
          ),
        ],
      ),
    );
  }
}

class EducationFormData {
  final TextEditingController degreeController = TextEditingController();
  final TextEditingController institutionController = TextEditingController();
  final TextEditingController yearController = TextEditingController();
  final TextEditingController cgpaController = TextEditingController();

  void dispose() {
    degreeController.dispose();
    institutionController.dispose();
    yearController.dispose();
    cgpaController.dispose();
  }
}

class ProjectFormData {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController techController = TextEditingController();
  final TextEditingController descController = TextEditingController();
  final TextEditingController githubController = TextEditingController();

  void dispose() {
    titleController.dispose();
    techController.dispose();
    descController.dispose();
    githubController.dispose();
  }
}

class ExperienceFormData {
  final TextEditingController roleController = TextEditingController();
  final TextEditingController companyController = TextEditingController();
  final TextEditingController durationController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  void dispose() {
    roleController.dispose();
    companyController.dispose();
    durationController.dispose();
    descriptionController.dispose();
  }
}

class CertificationFormData {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController issuerController = TextEditingController();
  final TextEditingController yearController = TextEditingController();

  void dispose() {
    titleController.dispose();
    issuerController.dispose();
    yearController.dispose();
  }
}