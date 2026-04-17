import 'dart:convert';
import 'dart:async';
import 'package:http/http.dart' as http;
import 'package:autoreply/features/subscription/services/subscription_service.dart';

class ApiClient {
  static const String adminApiKey = "67a576fc-e0fd-4299-848b-45e8a50a50e1";
  static const String baseUrl = "http://108.61.183.9:7708";
  static const String adminBaseUrl = "http://108.61.183.9";
  static const Duration _requestTimeout = Duration(seconds: 20);

  static Future<String> requireWaziperAccessToken() async {
    final accessToken = await SubscriptionService.instance.ensureWaziperAccessToken();
    if (accessToken.isEmpty) {
      throw Exception('Unable to load your WhatsApp workspace. Please sign in again.');
    }
    return accessToken;
  }

  static Future<Map<String, dynamic>> post(String endpoint, Map<String, dynamic> body) async {
    final url = Uri.parse('$baseUrl/$endpoint');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      ).timeout(_requestTimeout);

      print('API Response [$endpoint]: ${response.body}');

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Server Error: ${response.statusCode} ${response.reasonPhrase ?? ''}'.trim());
      }
    } on TimeoutException {
      throw Exception('Connection timeout. Please check server or internet connection.');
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
      final response = await http.get(uri).timeout(_requestTimeout);
      print('API Response [$endpoint]: ${response.body}');

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Server Error: ${response.statusCode} ${response.reasonPhrase ?? ''}'.trim());
      }
    } on TimeoutException {
      throw Exception('Connection timeout. Please check server or internet connection.');
    } catch (e) {
      throw Exception('Network Error: $e');
    }
  }

  static Future<Map<String, dynamic>> postToAdmin(String endpoint, Map<String, dynamic> body) async {
    final url = Uri.parse('$adminBaseUrl/$endpoint');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      ).timeout(_requestTimeout);

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Server Error: ${response.statusCode} ${response.reasonPhrase ?? ''}'.trim());
      }
    } on TimeoutException {
      throw Exception('Connection timeout. Please check server or internet connection.');
    } catch (e) {
      throw Exception('Network Error: $e');
    }
  }
}
