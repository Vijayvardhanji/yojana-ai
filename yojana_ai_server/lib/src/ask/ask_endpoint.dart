import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';

class AskEndpoint extends Endpoint {
  static const _models = [
    'gemini-flash-latest',
    'gemini-flash-lite-latest',
  ];

  Future<String> ask(Session session, String question) async {
    final key = session.passwords['geminiApiKey'];
    if (key == null) return 'Server par API key set nahi hai.';

    final body = jsonEncode({
      'contents': [
        {
          'parts': [
            {
              'text':
                  'Tum ek madadgaar assistant ho jo sarkari yojanaon aur forms ko '
                  'bahut saral bhasha mein samjhata hai. Jis bhasha mein sawal ho, '
                  'usi mein jawab do (Hindi, Hinglish ya English). Jawab chhota aur '
                  'step-by-step rakho.\n\nSawal: $question'
            }
          ]
        }
      ]
    });

    String lastError = 'unknown';
    for (final model in _models) {
      try {
        final res = await http
            .post(
              Uri.parse(
                'https://generativelanguage.googleapis.com/v1beta/models/$model:generateContent',
              ),
              headers: {
                'Content-Type': 'application/json',
                'x-goog-api-key': key,
              },
              body: body,
            )
            .timeout(const Duration(seconds: 8));
        if (res.statusCode == 200) {
          final data = jsonDecode(res.body);
          return data['candidates'][0]['content']['parts'][0]['text'] as String;
        }
        lastError = 'status ${res.statusCode}';
        session.log('Gemini $model error ${res.statusCode}: ${res.body}');
      } catch (e) {
        lastError = '$e';
        session.log('Gemini $model exception: $e');
      }
    }
    return 'AI abhi busy hai ($lastError). Kuch second baad dobara try karo.';
  }
}
