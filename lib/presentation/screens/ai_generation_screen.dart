import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/resume_provider.dart';

class AIGenerationScreen extends StatelessWidget {
  const AIGenerationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ResumeProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text("AI Generation")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () async {
                await provider.generateSummary();
              },
              child: const Text("Generate Summary"),
            ),
            const SizedBox(height: 16),
            if (provider.resume != null)
              Expanded(
                child: SingleChildScrollView(
                  child: Text(provider.resume!.summary),
                ),
              ),
          ],
        ),
      ),
    );
  }
}