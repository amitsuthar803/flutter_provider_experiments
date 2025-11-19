import 'package:monthly/models/post.dart';
import 'package:http/http.dart' as http;

class PostService {
  Future<List<Post>> getPosts() async {
    var uri = Uri.parse('https://jsonplaceholder.typicode.com/posts');
    var response = await http.get(uri);

    if (response.statusCode == 200) {
      var json = response.body;
      return postFromJson(json);
    }
    throw Exception("Failed to fetch posts");
  }
}
