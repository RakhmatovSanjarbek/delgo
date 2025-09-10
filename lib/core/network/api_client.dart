import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/constants.dart';

class ApiClient {
  Future<Map<String, dynamic>> post(
      String endpoint, {
        Map<String, dynamic>? body,
        Map<String, String>? queryParams,
      }) async {
    final uri = Uri.parse(
      "${Constants.baseUrl}$endpoint",
    ).replace(queryParameters: {"lang": "uz", ...?queryParams});

    final response = await http.post(
      uri,
      headers: {"Content-Type": "application/json"},
      body: body != null ? jsonEncode(body) : null,
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else if (response.statusCode == 404) {
      throw Exception("404");
    } else if (response.statusCode == 401) {
      final decoded = jsonDecode(response.body);
      throw Exception(decoded["message"] ?? "401 Unauthorized");
    } else {
      throw Exception(response.body);
    }
  }
}

