import 'dart:convert';

import 'package:btlt10/bai4/utils/app_constant.dart';
import 'package:http/http.dart' as http;

class UserService {
  static Future<dynamic> getUserById(String id) async {
    final url = Uri.parse('${AppConstant.baseUrl}/users/$id');
    print('GET $url');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Lỗi API: ${response.statusCode}');
    }
  }

  static Future<dynamic> updateUser(
    String id,
    Map<String, dynamic> data,
  ) async {
    final url = Uri.parse('${AppConstant.baseUrl}/users/$id');
    print('PUT $url');
    final response = await http.put(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );

    print('Status: ${response.statusCode}');
    print('Body: ${response.body}');

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Cập nhật thất bại: ${response.statusCode}');
    }
  }
}
