import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiClient {
  // Put your API base url here.
  // Example: https://apiforlearning.zendvn.com/api/v2
  static const String baseUrl = 'https://apiforlearning.zendvn.com/api/v2';

  final http.Client _client;

  ApiClient({http.Client? client}) : _client = client ?? http.Client();


  Future<Map<String, dynamic>> get(String path) async {
    final uri = Uri.parse('$baseUrl$path');

    final response = await _client.get(uri);

    // 1) Validate HTTP status
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('GET $uri failed: ${response.statusCode}\n${response.body}');
    }

    // 2) Decode JSON
    final decoded = jsonDecode(response.body);

    // 3) Validate JSON root type
    if (decoded is! Map<String, dynamic>) {
      throw Exception('Expected JSON object from $uri but got ${decoded.runtimeType}');
    }

    return decoded;
  }

  /// Returns ONLY the "data" field as a List.
  /// Use for endpoints like categories list or articles list.
  Future<List<dynamic>> getDataList(String path) async {
    final json = await get(path);

    final data = json['data'];
    if (data == null) return <dynamic>[];

    if (data is List) return data;

    throw Exception('Expected "data" to be a List for $path but got ${data.runtimeType}');
    }

  /// Returns ONLY the "data" field as a Map<String, dynamic>.
  /// Use for endpoints like article detail.
  Future<Map<String, dynamic>> getDataMap(String path) async {
    final json = await get(path);

    final data = json['data'];
    if (data == null) return <String, dynamic>{};

    if (data is Map<String, dynamic>) return data;

    throw Exception('Expected "data" to be a Map for $path but got ${data.runtimeType}');
  }
}