import 'package:monthly/models/post.dart';
import 'package:monthly/models/user.dart';
import 'package:monthly/services/post_service.dart';
import 'package:monthly/services/user_service.dart';

class AppRepository {
  final UserService userService;
  final PostService postService;

  AppRepository({required this.postService, required this.userService});

  // Fetch all posts
  Future<List<Post>> fetchPosts() async {
    final posts = await postService.getPosts();
    return posts;
  }

  Future<List<User>> fetchUsers() async {
    final users = await userService.getUsers();
    return users;
  }

  // Combine data example (advanced)
  Future<Map<String, dynamic>> fetchPostWithUser(int postId) async {
    final posts = await postService.getPosts();
    final users = await userService.getUsers();

    final post = posts.firstWhere((p) => p.id == postId);
    final user = users.firstWhere((u) => u.id == post.userId);

    return {"post": post, "user": user};
  }
}
