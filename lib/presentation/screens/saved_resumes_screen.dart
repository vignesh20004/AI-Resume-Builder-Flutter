import 'package:flutter/material.dart';
import '../../data/models/resume_model.dart';
import '../../data/services/local_storage_service.dart';

class SavedResumesScreen extends StatefulWidget {
  const SavedResumesScreen({super.key});

  @override
  State<SavedResumesScreen> createState() => _SavedResumesScreenState();
}

class _SavedResumesScreenState extends State<SavedResumesScreen> {
  List<ResumeModel> resumes = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadResumes();
  }

  Future<void> loadResumes() async {
    final data = await LocalStorageService.getResumes();
    setState(() {
      resumes = data;
      isLoading = false;
    });
  }

  Future<void> deleteResume(String id) async {
    await LocalStorageService.deleteResume(id);
    await loadResumes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Saved Resumes"),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : resumes.isEmpty
          ? const Center(child: Text("No saved resumes found"))
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: resumes.length,
        itemBuilder: (context, index) {
          final resume = resumes[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: const CircleAvatar(
                child: Icon(Icons.description_outlined),
              ),
              title: Text(
                resume.fullName,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(resume.email),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.red),
                onPressed: () => deleteResume(resume.id),
              ),
            ),
          );
        },
      ),
    );
  }
}