import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://localhost:3000";
  // static const String baseUrl = "http://10.0.2.2:3000"; kalau ganti ke hp/emulator

  static Future<String?> login(String email, String password) async {
    final response = await http.post(
      Uri.parse("$baseUrl/api/auth/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['token'];
    } else {
      return null;
    }
  }
  static Future<bool> createCulture(
    String token,
    String title,
    String description,
    String category,
    String location,
  ) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/api/culture"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode({
          "title": title,
          "description": description,
          "category": category,
          "location": location,
        }),
      );

      print("CREATE STATUS: ${response.statusCode}");
      print("CREATE BODY: ${response.body}");

      return response.statusCode == 200;
    } catch (e) {
      print("ERROR CREATE: $e");
      return false;
    }
  }
  static Future<List<dynamic>> getCultures(String token) async {
    try {
      final response = await http.get(
        Uri.parse("$baseUrl/api/culture"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      print("GET STATUS: ${response.statusCode}");
      print("GET BODY: ${response.body}");

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return [];
      }
    } catch (e) {
      print("ERROR GET: $e");
      return [];
    }
  }
}