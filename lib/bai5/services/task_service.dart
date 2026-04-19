import 'dart:convert';
import 'package:btlt10/bai5/utils/app_constant.dart';
import 'package:http/http.dart' as http;

class TaskService {
  static Future<List<dynamic>> getTasks() async {
    final url = Uri.parse('${AppConstant.baseUrl}/tasks');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Lỗi API Get Tasks: ${response.statusCode}');
    }
  }

  static Future<bool> deleteTask(String id) async {
    final url = Uri.parse('${AppConstant.baseUrl}/tasks/$id');
    final response = await http.delete(url);

    if (response.statusCode == 200 || response.statusCode == 204) {
      return true;
    } else {
      throw Exception('Lỗi API Delete Task: ${response.statusCode}');
    }
  }
}
