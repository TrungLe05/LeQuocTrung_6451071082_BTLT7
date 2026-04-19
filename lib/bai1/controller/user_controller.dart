import 'package:btlt10/bai1/Services/user_service.dart';
import 'package:btlt10/bai1/models/User.dart';
import 'package:btlt10/bai1/utils/app_constant.dart';

class UserController{
  Future<List<User>> fetchUsers() async {
    final data = await UserService.getListUser(AppConstant.userEndPoint);

    return (data as List)
    .map((json) => User.fromMap(json))
    .toList();
  }
}