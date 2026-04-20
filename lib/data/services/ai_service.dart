import 'dart:convert';
import 'package:http/http.dart' as http;

class AIService {
  static const String apiKey = 'YOUR_API_KEY';
  static const String endpoint = 'https://api.openai.com/v1/chat/completions';
  static const String model = 'gpt-4o-mini';

  static Future<String> _sendPrompt(String prompt) async {
    final response = await http.post(
      Uri.parse(endpoint),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $apiKey',
      },
      body: jsonEncode({
        "model": model,
        "messages": [
          {
            "role": "system",
            "content":
            "You are an expert ATS resume writing assistant. Return clean professional text only."
          },
          {"role": "user", "content": prompt}
        ],
        "temperature": 0.7
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['choices'][0]['message']['content'].toString().trim();
    } else {
      throw Exception("AI request failed: ${response.body}");
    }
  }

  static Future<String> generateSummary({
    required List<String> skills,
    required List<String> projects,
    required List<String> experiences,
  }) async {
    return _sendPrompt("""
Write a professional ATS-friendly resume summary in 3 to 4 lines.

Skills: ${skills.join(', ')}
Projects: ${projects.join(', ')}
Experience/Roles: ${experiences.join(', ')}

Make it strong for fresher or early-career software, AI, or data roles.
""");
  }

  static Future<String> generateObjective({
    required List<String> skills,
    required List<String> projects,
  }) async {
    return _sendPrompt("""
Write a concise career objective for a student/fresher.

Skills: ${skills.join(', ')}
Projects: ${projects.join(', ')}

Keep it professional, confident, and resume-ready.
""");
  }

  static Future<String> improveProjectDescription(String projectText) async {
    return _sendPrompt("""
Rewrite this project description into 3 strong ATS-friendly bullet points with action verbs.

Project description:
$projectText
""");
  }

  static Future<String> improveExperience(String experienceText) async {
    return _sendPrompt("""
Rewrite this work/internship experience into professional resume bullet points.

Text:
$experienceText
""");
  }
}