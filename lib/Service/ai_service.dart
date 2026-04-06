import 'dart:convert';
import 'package:http/http.dart' as http;

class AiService {
  final String apiKey =
      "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";

  Future<String> sendMessage(String message) async {
    final response = await http.post(
      Uri.parse("https://openrouter.ai/api/v1/chat/completions"),
      headers: {
        "Authorization": "Bearer $apiKey",
        "Content-Type": "application/json",
      },

      body: jsonEncode({
        "model": "openai/gpt-3.5-turbo",
        "messages": [
          {"role": "user", "content": message},
        ],
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return data["choices"][0]["message"]["content"];
    } else {
      return "Error: ${data["error"]?["message"]}";
    }
  }
}
