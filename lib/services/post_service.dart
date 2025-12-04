import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;
import 'package:todo_app/api/api_endPoints.dart';
import 'package:todo_app/models/comment_model.dart';
import 'package:todo_app/models/post_model.dart';

class PostService {
  final client = http.Client();

  Future<List<PostModel>?> getAllPosts() async {
    try {
      final response = await client.get(
        Uri.parse(
          "${API().baseUrl}${API().postEndPoint}", // ✔ FIXED HERE
        ),
      );

      if (response.statusCode == 200) {
        final List<dynamic> responseBody = jsonDecode(response.body);
        final List<PostModel> posts = responseBody
            .map((json) => PostModel.fromJson(json))
            .toList();
        return posts;
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  Future<List<CommentModel>?> getComments(int? id) async {
    try {
      final response = await client.get(
        Uri.parse("${API().baseUrl}${API().commentEndPoint}$id"),
      );
      if (response.statusCode == 200) {
        final List responsebody = jsonDecode(response.body);
        final List<CommentModel> comments = responsebody
            .map((json) => CommentModel.fromJson(json))
            .toList();
        return comments;
      }
    } catch (e) {
      print(e);
    }
  }
}
