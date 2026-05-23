import 'dart:convert';
import 'package:http/http.dart' as http;

class Connection {
  Future<List<dynamic>> fetchdata() async {
    // 1. Get the domain Flutter Web is running on (e.g., http://localhost:54321)
    final baseUri = Uri.base;

    // 2. Build the full proxy URL dynamically
    final url = Uri.http('${baseUri.host}:${baseUri.port}', '/api/jokes');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body) as List<dynamic>;
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  }
}