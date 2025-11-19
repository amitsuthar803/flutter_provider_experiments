import 'package:flutter/material.dart';
import 'package:monthly/models/user.dart';
import 'package:monthly/repository/app_repository.dart';

class UserProvider with ChangeNotifier {
  final AppRepository _repository;

  UserProvider(this._repository);

  List<User> _users = [];
  bool _loading = false;
  String? _error;

  List<User> get users => _users;
  bool get isLoading => _loading;
  String? get error => _error;

  Future<void> fetchUsers() async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _repository.fetchUsers();
      _users = response;
    } catch (e) {
      _error = e.toString();
      _users = [];
    }

    _loading = false;
    notifyListeners();
  }
}
