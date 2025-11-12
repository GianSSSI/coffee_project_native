import 'dart:convert';
import 'package:coffee_project_less_packages/helpers/exceptions/api_exception.dart';
import 'package:http/http.dart' as http;

class ApiService {
  ApiService._internal();

  static final ApiService _instance = ApiService._internal();

  factory ApiService() => _instance;

  final String baseUrl = "https://api.sampleapis.com/coffee";

  Future<dynamic> get(String endpoint) async {
    final url = Uri.parse("$baseUrl/$endpoint");

    try {
      final response = await http.get(url);

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return json.decode(response.body);
      } else {
        throw ApiException("Server error: ${response.statusCode}");
      }
    } catch (e) {
      throw ApiException("Network error: $e");
    }
  }
}
