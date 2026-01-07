import 'dart:convert';
import 'package:http/http.dart' as http;

class AiSupportService {
  AiSupportService._();
  static final instance = AiSupportService._();

  static const _apiKey = 'PUT_YOUR_GEMINI_API_KEY_HERE';
  static const _endpoint =
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-pro:generateContent';

  // =========================
  // 🚨 CRISIS DETECTION
  // =========================
  bool isCrisisMessage(String text) {
    final t = text.toLowerCase();
    return t.contains('suicide') ||
        t.contains('kill myself') ||
        t.contains('end my life') ||
        t.contains('self harm');
  }

  String crisisResponse() => '''
I’m really sorry you’re feeling this overwhelmed.
You’re not alone.

🇮🇳 India:
• AASRA: 91-22-27546669
• Kiran: 1800-599-0019

If you're elsewhere, local emergency services can help.
I’m here with you.
''';

  bool canStoreMemory(String text) => !isCrisisMessage(text);

  // =========================
  // 🤖 REAL GEMINI RESPONSE
  // =========================
  Future<String> generateResponse({
    required String userMessage,
    required String mood,
    required List<String> emotions,
  }) async {
    final prompt = '''
User mood: $mood
User emotions: ${emotions.join(', ')}

Respond with warmth, empathy, and curiosity.
User says: "$userMessage"
''';

    final res = await http.post(
      Uri.parse('$_endpoint?key=$_apiKey'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'contents': [
          {
            'parts': [
              {'text': prompt}
            ]
          }
        ]
      }),
    );

    final data = jsonDecode(res.body);
    return data['candidates']?[0]?['content']?['parts']?[0]?['text'] ??
        "I'm here with you.";
  }

  // =========================
  // 🧠 MEMORY SUMMARY
  // =========================
  Future<String> summarizeForMemory({
    required List<String> safeUserMessages,
  }) async {
    if (safeUserMessages.isEmpty) {
      return 'User is exploring emotions and seeking calm support.';
    }

    final prompt = '''
Summarize emotional patterns (no events, no crisis).
Max 3 sentences.
Messages:
${safeUserMessages.join('\n')}
''';

    final res = await http.post(
      Uri.parse('$_endpoint?key=$_apiKey'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'contents': [
          {
            'parts': [
              {'text': prompt}
            ]
          }
        ]
      }),
    );

    final data = jsonDecode(res.body);
    return data['candidates']?[0]?['content']?['parts']?[0]?['text'] ??
        'User is building emotional awareness.';
  }
}
