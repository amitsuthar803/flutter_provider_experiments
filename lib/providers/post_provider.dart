import 'package:flutter/material.dart';
import 'package:monthly/models/post.dart';
import 'package:monthly/repository/app_repository.dart';

class PostProvider extends ChangeNotifier {
  final AppRepository repository;

  PostProvider(this.repository);

  List<Post> _posts = [];
  bool _loading = false;
  String? _error;

  List<Post> get posts => _posts;
  bool get isLoading => _loading;
  String? get error => _error;

  Future<void> fetchPosts() async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await repository.fetchPosts();
      _posts = response;
    } catch (e) {
      _error = e.toString();
      _posts = [];
    }

    _loading = false;
    notifyListeners();
  }
}
