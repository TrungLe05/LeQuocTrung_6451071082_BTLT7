import 'package:btlt10/bai4/models/user.dart';
import 'package:btlt10/bai4/services/user_service.dart';

class UserController {
  Future<User> getUserById(String id) async {
    final data = await UserService.getUserById(id);
    return User.fromMap(data);
  }

  Future<User?> updateUser(String id, User user) async {
    try {
      final data = await UserService.updateUser(id, user.toJson());
      return User.fromMap(data);
    } catch (e) {
      print('Update user error: $e');
      return null;
    }
  }
}
