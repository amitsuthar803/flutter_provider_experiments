import 'package:flutter/widgets.dart';
import 'package:monthly/models/comment.dart';
import 'package:monthly/services/comment_service.dart';

class CommentProvider extends ChangeNotifier {
  final CommentService commentService;

  CommentProvider(this.commentService);

  List<Comment> _comments = [];
  bool _loading = false;
  String? _error;

  List<Comment> get comments => _comments;
  bool get isLoading => _loading;
  String? get error => _error;

  Future<void> fetchComments() async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await commentService.fetchComments();
      _comments = response;
    } catch (e) {
      _error = e.toString();
      _comments = [];
    }

    _loading = false;
    notifyListeners();
  }

  Future<void> fetchCommentsByPost(int postId) async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await commentService.fetchCommentsByPost(postId);
      _comments = response;
    } catch (e) {
      _error = e.toString();
      _comments = [];
    }

    _loading = false;
    notifyListeners();
  }
}
