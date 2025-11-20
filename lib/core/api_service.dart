import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:qurinom_chat_demo/core/constants.dart';

class ApiService {
  final http.Client client;

  ApiService({required this.client});

  Future<dynamic> post({
    required String endpoint,
    required Map<String, dynamic> body,
    Map<String, String>? headers,
  }) async {
    final url = Uri.parse('${ApiConstants.baseUrl}$endpoint');
    final defaultHeaders = {'Content-Type': 'application/json'};
    final finalHeaders = {...defaultHeaders, ...?headers};

    try {
      print('[API] POST $endpoint - Sending: ${jsonEncode(body)}');
      
      final response = await client.post(
        url,
        headers: finalHeaders,
        body: jsonEncode(body),
      );

      print('[API] POST $endpoint - Status: ${response.statusCode}');
      print('[API] Response: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        final decodedResponse = jsonDecode(response.body);
        
        // Handle encrypted response format: {"encrypted":true,"data":{...}}
        if (decodedResponse is Map && decodedResponse.containsKey('encrypted') && decodedResponse['encrypted'] == true) {
          print('[API] Detected encrypted response, unwrapping data');
          return decodedResponse['data'] ?? decodedResponse;
        }
        
        return decodedResponse;
      } else {
        final errorBody = response.body.isNotEmpty ? response.body : 'No response body';
        print('[API] Error response: $errorBody');
        throw ApiException(
          message: 'API Error ${response.statusCode}: $errorBody',
          statusCode: response.statusCode,
          body: errorBody,
        );
      }
    } on ApiException {
      rethrow;
    } catch (e) {
      print('[API] Network error: $e');
      throw ApiException(message: 'Network error: ${e.toString()}');
    }
  }

  Future<dynamic> get({
    required String endpoint,
    Map<String, String>? headers,
  }) async {
    final url = Uri.parse('${ApiConstants.baseUrl}$endpoint');
    final defaultHeaders = {'Content-Type': 'application/json'};
    final finalHeaders = {...defaultHeaders, ...?headers};

    try {
      print('[API] GET $endpoint');
      
      final response = await client.get(
        url,
        headers: finalHeaders,
      );

      print('[API] GET $endpoint - Status: ${response.statusCode}');
      print('[API] Response: ${response.body}');

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw ApiException(
          message: 'Failed with status ${response.statusCode}',
          statusCode: response.statusCode,
          body: response.body,
        );
      }
    } catch (e) {
      print('[API] GET Error: $e');
      throw ApiException(message: e.toString());
    }
  }
}

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final String? body;

  ApiException({
    required this.message,
    this.statusCode,
    this.body,
  });

  @override
  String toString() => message;
}
