import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiClient {
  static const String waziparAccessToken = "692fbc0826bbd";
  static const String baseUrl = "http://108.61.183.9:7708";

  static Future<Map<String, dynamic>> post(String endpoint, Map<String, dynamic> body) async {
    final url = Uri.parse('$baseUrl/$endpoint');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      print('API Response [$endpoint]: ${response.body}');

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Server Error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network Error: $e');
    }
  }

  // Fallback testing delay
  static Future<void> simulateDelay([int milliseconds = 1500]) async {
    await Future.delayed(Duration(milliseconds: milliseconds));
  }

  static Future<Map<String, dynamic>> get(String endpoint, [Map<String, dynamic>? query]) async {
    final uri = Uri.parse('$baseUrl/$endpoint').replace(
      queryParameters: query?.map(
        (key, value) => MapEntry(key, value?.toString() ?? ''),
      ),
    );

    try {
      final response = await http.get(uri);
      print('API Response [$endpoint]: ${response.body}');

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Server Error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network Error: $e');
    }
  }
}
