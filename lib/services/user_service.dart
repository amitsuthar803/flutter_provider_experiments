import 'package:monthly/models/user.dart';
import 'package:http/http.dart' as http;

class UserService {
  Future<List<User>> getUsers() async {
    final uri = Uri.parse('https://jsonplaceholder.typicode.com/users');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final json = response.body;
      return userFromJson(json);
    }
    throw Exception("Failed to fetch users");
  }
}
