import 'dart:convert';
import 'package:http/http.dart' as http;
import '../error/failures.dart';

class ApiClient {
  final http.Client client;

  ApiClient({http.Client? client}) : client = client ?? http.Client();

  /// Executes an HTTP GET request to a REST API endpoint
  Future<Map<String, dynamic>> getJson(String url) async {
    try {
      final response = await client.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        return json.decode(response.body) as Map<String, dynamic>;
      } else {
        throw ServerFailure(
            'HTTP GET error ${response.statusCode}: ${response.reasonPhrase}');
      }
    } catch (e) {
      if (e is ServerFailure) rethrow;
      throw NetworkFailure('HTTP GET network error: ${e.toString()}');
    }
  }

  /// Executes an HTTP POST request to a REST API endpoint with a JSON body payload
  Future<Map<String, dynamic>> postJson(
      String url, Map<String, dynamic> body) async {
    try {
      final response = await client.post(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: json.encode(body),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return json.decode(response.body) as Map<String, dynamic>;
      } else {
        throw ServerFailure(
            'HTTP POST error ${response.statusCode}: ${response.reasonPhrase}');
      }
    } catch (e) {
      if (e is ServerFailure) rethrow;
      throw NetworkFailure('HTTP POST network error: ${e.toString()}');
    }
  }
}
