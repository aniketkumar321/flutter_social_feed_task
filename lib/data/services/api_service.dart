import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/comment_model.dart';
import '../models/post_model.dart';
import '../models/user_model.dart';

class ApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<Post>> fetchPosts({int start = 0, int limit = 10}) async {
    final uri = Uri.parse('$_baseUrl/posts?_start=$start&_limit=$limit');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
      return data.map((e) => Post.fromJson(e as Map<String, dynamic>)).toList();
    }
    throw Exception('Failed to load posts');
  }

  Future<User> fetchUser(int userId) async {
    final uri = Uri.parse('$_baseUrl/users/$userId');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data =
          jsonDecode(response.body) as Map<String, dynamic>;
      return User.fromJson(data);
    }
    throw Exception('Failed to load user');
  }

  Future<List<Comment>> fetchComments(int postId) async {
    final uri = Uri.parse('$_baseUrl/comments?postId=$postId');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
      return data
          .map((e) => Comment.fromJson(e as Map<String, dynamic>))
          .toList();
    }
    throw Exception('Failed to load comments');
  }
}
