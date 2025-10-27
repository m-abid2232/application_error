import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static Future<String> checkLinkSafety(String url) async {
    try {
      // TODO: paste your API URL here
      final apiUrl = "https://your-ai-model-endpoint.com/check";

      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"link": url}),
      );

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body);
        return result['status'] ?? "Unknown response";
      } else {
        return "Server error: ${response.statusCode}";
      }
    } catch (e) {
      return "Error checking link: $e";
    }
  }
}
