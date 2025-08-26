import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiClient {
  static const String baseUrl =
      "https://685e3cfe7b57aebd2af89ca4.mockapi.io/posts/Posts";

  static Future<List<dynamic>> getPosts() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception("Failed to fetch posts");
      }
    } catch (e) {
      return [];
    }
  }

  static Future<Map<String, dynamic>> createPost(
    Map<String, dynamic> data,
  ) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      body: jsonEncode(data),
      headers: {'Content-Type': 'application/json'},
    );
    if (response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to create post");
    }
  }

  static Future<Map<String, dynamic>> updatePost(
    String id,
    Map<String, dynamic> data,
  ) async {
    final response = await http.put(
      Uri.parse('$baseUrl/$id'),
      body: jsonEncode(data),
      headers: {'Content-Type': 'application/json'},
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to update post");
    }
  }

  static Future<void> deletePost(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));
    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception("Failed to delete post");
    }
  }
}
