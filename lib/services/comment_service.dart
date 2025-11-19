import 'package:http/http.dart' as http;
import 'package:monthly/models/comment.dart';

class CommentService {
  Future<List<Comment>> fetchComments() async {
    final url = Uri.parse('https://jsonplaceholder.typicode.com/comments');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      var json = response.body;
      return commentFromJson(json);
    }
    throw Exception("Failed to fetch comments");
  }

  Future<List<Comment>> fetchCommentsByPost(int postId) async {
    final url = Uri.parse(
      'https://jsonplaceholder.typicode.com/comments?postId=$postId',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      var json = response.body;
      return commentFromJson(json);
    }
    throw Exception("Failed to load comments");
  }
}
