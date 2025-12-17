
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  Future<List<Comment>> getComments() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/comments'),
    );

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      List<Comment> comments = data.map((e) => Comment.fromJson(e)).toList();
      return comments;
    } else {
      throw Exception('Failed to load comments');
    }
  }
}

class Comment {
  final int postId;
  final int id;
  final String name;
  final String email;
  final String body;

  Comment({
  required this.postId,
  required this.id,
  required this.name,
  required this.email,
  required this.body,
  });

  factory Comment.fromJson(Map<String, dynamic> json) {
  return Comment(
  postId: json['postId'],
  id: json['id'],
  name: json['name'],
  email: json['email'],
  body: json['body'],
  );
  }
  }


