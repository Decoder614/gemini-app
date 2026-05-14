import 'package:http/http.dart' as http;
import 'dart:convert';

class GeminiRepository {
  final String _apiKey = "AIzaSyD1IEACu1832SzcCSIQwdcIdaWhzzQw_qE";
  final String _baseUrl = "https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent";

  Future<String> sendMessage(String message) async {
    final response = await http.post(
      Uri.parse('$_baseUrl?key=$_apiKey'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        "contents": [
          {
            "parts": [
              {"text": message}
            ]
          }
        ]
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['candidates'][0]['content']['parts'][0]['text'];
    } else {
      throw Exception('Failed to load response: ${response.body}');
    }
  }
}
